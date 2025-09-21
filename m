From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelib: init at 0-unstable-2025-12-12
Date: Sun, 21 Sep 2025 09:38:50 +0000
Message-ID: <444811.rc2366149320@nixpkgs.nixlore.dev>
In-Reply-To: <444811.patch.7ac2830456a3@nixpkgs.nixlore.dev>
References: <444811@nixpkgs.nixlore.dev> <444811.patch.7ac2830456a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444811#discussion_r2366149320
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelib/package.nix b/pkgs/by-name/wa/wavelib/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```
unused
