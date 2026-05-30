From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariannefont: init at 0-unstable-2021-12-05
Date: Sat, 30 May 2026 17:39:42 +0000
Message-ID: <526013.rc3329081621@nixpkgs.nixlore.dev>
In-Reply-To: <526013.patch.45e23b018714@nixpkgs.nixlore.dev>
References: <526013@nixpkgs.nixlore.dev> <526013.patch.45e23b018714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526013#discussion_r3329081621
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mariannefont/package.nix b/pkgs/by-name/ma/mariannefont/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "mariannefont";
> +  version = "1.0";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
```suggestion
  version = "0-unstable-2021-12-05";
```
don't forget to adjust commit message and pr title accordingly
