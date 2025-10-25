From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoupnp: init at 0.5.1
Date: Sat, 25 Oct 2025 03:31:09 +0000
Message-ID: <454205.rc2462406681@nixpkgs.nixlore.dev>
In-Reply-To: <454205.patch.980873322d12@nixpkgs.nixlore.dev>
References: <454205@nixpkgs.nixlore.dev> <454205.patch.980873322d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454205#discussion_r2462406681
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoupnp/package.nix b/pkgs/by-name/au/autoupnp/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "autoupnp";
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "projg2";
> +    repo = "autoupnp";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
