From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: Disable in-tree module.
Date: Tue, 14 Oct 2025 05:10:08 +0000
Message-ID: <451474.rc2427926196@nixpkgs.nixlore.dev>
In-Reply-To: <451474.rc2425734568@nixpkgs.nixlore.dev>
References: <451474@nixpkgs.nixlore.dev> <451474.rc2425734568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451474#discussion_r2427926196
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/latest-kernel.nix b/nixos/modules/installer/cd-dvd/latest-kernel.nix
> @@ -2,6 +2,7 @@
>  {
>    boot.kernelPackages = pkgs.linuxPackages_latest;
>    boot.supportedFilesystems.zfs = false;
> +  boot.supportedFilesystems.bcachefs = true;

@alyssais Yea, my expectation is very much that bcachefs will be ready for a new `_latest` before it's even released. We should remove this if that ever fails to be true, even once.
