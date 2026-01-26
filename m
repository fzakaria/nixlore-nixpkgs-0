From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to pkgs/by-name
Date: Mon, 26 Jan 2026 03:09:30 +0000
Message-ID: <483842.rc2726231643@nixpkgs.nixlore.dev>
In-Reply-To: <483842.patch.7df68118d1cf@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev> <483842.patch.7df68118d1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842#discussion_r2726231643
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tikzit/package.nix b/pkgs/by-name/ti/tikzit/package.nix
> @@ -1,16 +1,12 @@
> [...]
> -  qtbase,
> -  poppler,
>    flex,
>    bison,
>  }:
>  
> -mkDerivation {
> +libsForQt5.mkDerivation {

same here, see #180841
