From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.14.13 -> 1.14.15
Date: Sun, 01 Mar 2026 09:05:30 +0000
Message-ID: <494074.rc2868683219@nixpkgs.nixlore.dev>
In-Reply-To: <494074.patch.b5f5d0a9a126@nixpkgs.nixlore.dev>
References: <494074@nixpkgs.nixlore.dev> <494074.patch.b5f5d0a9a126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494074#discussion_r2868683219
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -77,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Extensible Virtual Display Interface";
>      homepage = "https://www.displaylink.com/";
>      license = with lib.licenses; [

https://github.com/DisplayLink/evdi#licensing

> Remaining files and subfolders (unless a separate LICENSE file states otherwise) are licensed under MIT license.

Should we also add MIT to the list?
