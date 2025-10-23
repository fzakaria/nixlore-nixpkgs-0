From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Thu, 23 Oct 2025 11:44:16 +0000
Message-ID: <454801.rc2454842957@nixpkgs.nixlore.dev>
In-Reply-To: <454801.patch.6e978ef038fd@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev> <454801.patch.6e978ef038fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#discussion_r2454842957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbit/package.nix b/pkgs/by-name/ni/nixbit/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nixbit";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "pbek";
> +    repo = "nixbit";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
