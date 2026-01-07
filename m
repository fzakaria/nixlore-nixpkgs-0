From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.3 -> 9.4
Date: Wed, 07 Jan 2026 20:03:08 +0000
Message-ID: <445074.rc2669906735@nixpkgs.nixlore.dev>
In-Reply-To: <445074.patch.a28c3b633799@nixpkgs.nixlore.dev>
References: <445074@nixpkgs.nixlore.dev> <445074.patch.a28c3b633799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445074#discussion_r2669906735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/package.nix b/pkgs/by-name/cu/cups-kyodialog/package.nix
> @@ -40,9 +40,8 @@ stdenv.mkDerivation rec {
>      # 3. Locate e.g. "Linux Print Driver (9.3)" in the list
>      urls = [
>        "https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/KyoceraLinuxPackages_${date}_tar_gz.download.gz"

```suggestion
      "https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/KyoceraLinuxPackages_${date}_tar_gz.download.gz"
      "https://web.archive.org/web/20260107200228/https://www.kyoceradocumentsolutions.us/content/dam/download-center-americas-cf/us/drivers/drivers/KyoceraLinuxPackages_${date}_tar_gz.download.gz"
```
