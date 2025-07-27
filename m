From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/waydroid-script: init
Date: Sun, 27 Jul 2025 15:17:46 +0000
Message-ID: <428862.rc2234027465@nixpkgs.nixlore.dev>
In-Reply-To: <428862.patch.2061ae346971@nixpkgs.nixlore.dev>
References: <428862@nixpkgs.nixlore.dev> <428862.patch.2061ae346971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428862#discussion_r2234027465
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-script/package.nix b/pkgs/by-name/wa/waydroid-script/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  fetchFromGitHub,
> +  stdenv,
> +  lib,
> +  makeWrapper,
> +}:
> +stdenv.mkDerivation rec {
> +  name = "waydroid-script";
> +  version = "unstable-2025-07-13";

```suggestion
  version = "0-unstable-2025-07-13";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
