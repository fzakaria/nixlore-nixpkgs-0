From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rv8: init at 0-unstable-2018-09-22
Date: Mon, 28 Jul 2025 19:49:00 +0000
Message-ID: <429161.rc2237717124@nixpkgs.nixlore.dev>
In-Reply-To: <429161.patch.5556c1b67c59@nixpkgs.nixlore.dev>
References: <429161@nixpkgs.nixlore.dev> <429161.patch.5556c1b67c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429161#discussion_r2237717124
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rv/rv8/package.nix b/pkgs/by-name/rv/rv8/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation {
> +  pname = "rv8";
> +  version = "2018-09-22";

```suggestion
  version = "0-unstable-2018-09-22";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
