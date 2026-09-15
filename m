From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qmk_hid, qmk-udev-rules: update versions, add telometto as maintainer
Date: Tue, 15 Sep 2026 13:23:12 +0000
Message-ID: <517243.rc4016057384@nixpkgs.nixlore.dev>
In-Reply-To: <517243.patch.774adc9d1308@nixpkgs.nixlore.dev>
References: <517243@nixpkgs.nixlore.dev> <517243.patch.774adc9d1308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517243#discussion_r4016057384
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmk-udev-rules/package.nix b/pkgs/by-name/qm/qmk-udev-rules/package.nix
> @@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Official QMK udev rules list";
>      platforms = lib.platforms.linux;
>      license = lib.licenses.gpl2Only;
> -    maintainers = with lib.maintainers; [ miniharinn ];
> +    maintainers = with lib.maintainers; [
> +      miniharinn
> +      mrdev023

Move this change onto https://github.com/NixOS/nixpkgs/pull/517243/changes/6aa7e87a197b8e715818b828ec6692e7a062552a.

I think it's better to add me on all packages on dedicated commit.

Ex: qmk, qmk_hid, qmk-udev-rules: add mrdev023 as maintainer
