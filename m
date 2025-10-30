From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentrack: move to by-name, 2023.3.0 -> 2024.1.1-unstable-2025-10-29
Date: Thu, 30 Oct 2025 07:09:07 +0000
Message-ID: <456771.rc2476648325@nixpkgs.nixlore.dev>
In-Reply-To: <456771.patch.c38cd91cbba2@nixpkgs.nixlore.dev>
References: <456771@nixpkgs.nixlore.dev> <456771.patch.c38cd91cbba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456771#discussion_r2476648325
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentrack/aruco.nix b/pkgs/by-name/op/opentrack/aruco.nix
> @@ -4,38 +4,39 @@
> [...]
>    opencv4,
> +  opentrack,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "opentrack-aruco";
> -  version = "unstable-20190303";
> +  version = "unstable-2022-03-10";

Someone pointed out to me that the latest guidelines mandate a version string starting with a number. The latest released version if any, or zero. https://github.com/NixOS/nixpkgs/blob/6857dc8712c345f804cf87ffc0324e6f361364ec/pkgs/README.md#versioning


```suggestion
  version = "0-unstable-2022-03-10";
```
