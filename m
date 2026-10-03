From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cogfly: init at 1.2.5
Date: Sat, 03 Oct 2026 16:02:09 +0000
Message-ID: <560694.rc4173841646@nixpkgs.nixlore.dev>
In-Reply-To: <560694.patch.e31a2340212e@nixpkgs.nixlore.dev>
References: <560694@nixpkgs.nixlore.dev> <560694.patch.e31a2340212e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560694#discussion_r4173841646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cogfly/package.nix b/pkgs/by-name/co/cogfly/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cogfly";
> +  version = "1.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nix-main";
> +    repo = "Cogfly";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
