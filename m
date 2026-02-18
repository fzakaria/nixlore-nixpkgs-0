From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrite64: init at 0.1.0
Date: Wed, 18 Feb 2026 03:36:24 +0000
Message-ID: <491581.rc2820180184@nixpkgs.nixlore.dev>
In-Reply-To: <491581.patch.26d9469a5abe@nixpkgs.nixlore.dev>
References: <491581@nixpkgs.nixlore.dev> <491581.patch.26d9469a5abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491581#discussion_r2820180184
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrite64/package.nix b/pkgs/by-name/py/pyrite64/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pyrite64";
> +  version = "0.1.0";
> +
> +  src = fetchgit {

```suggestion
  src = fetchFromGitHub {
```
