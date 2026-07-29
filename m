From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disk_indicator: fix version, license
Date: Wed, 29 Jul 2026 12:57:20 +0000
Message-ID: <546923.rc3674429108@nixpkgs.nixlore.dev>
In-Reply-To: <546923.patch.96539b04e122@nixpkgs.nixlore.dev>
References: <546923@nixpkgs.nixlore.dev> <546923.patch.96539b04e122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546923#discussion_r3674429108
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disk_indicator/package.nix b/pkgs/by-name/di/disk_indicator/package.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "disk-indicator";
> -  version = "unstable-2018-12-18";
> +  version = "0.2.1-unstable-2018-12-18";

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```
