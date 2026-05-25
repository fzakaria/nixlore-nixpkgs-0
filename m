From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: drop boot.vesa
Date: Mon, 25 May 2026 06:22:30 +0000
Message-ID: <518397.rc3296410460@nixpkgs.nixlore.dev>
In-Reply-To: <518397.rc3296389134@nixpkgs.nixlore.dev>
References: <518397@nixpkgs.nixlore.dev> <518397.rc3296389134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518397#discussion_r3296410460
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -162,6 +162,8 @@
> 
> +- `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.

Done
