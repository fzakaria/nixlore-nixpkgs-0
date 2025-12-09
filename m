From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: Fix hash mismatch for aarch64
Date: Tue, 09 Dec 2025 09:59:24 +0000
Message-ID: <469245.rc2601914144@nixpkgs.nixlore.dev>
In-Reply-To: <469245.patch.0d2f9b11c151@nixpkgs.nixlore.dev>
References: <469245@nixpkgs.nixlore.dev> <469245.patch.0d2f9b11c151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469245#discussion_r2601914144
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
> @@ -47,8 +50,8 @@ let
>        aarch64-linux = {
>          version = "4.1.0.13";
>          src = fetchurl {
> -          url = "https://web.archive.org/web/20251106024910/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage";
> -          hash = "sha256-/d5crM6IGd0k0fSlBSQx4TpIVX/8iib+an0VMkWMNdw=";
> +          url = "https://web.archive.org/web/20251209092116/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage";

If you bump the date are you sure the version is the same?
