From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php81: remove
Date: Sat, 04 Oct 2025 08:57:48 +0000
Message-ID: <448348.rc2403861915@nixpkgs.nixlore.dev>
In-Reply-To: <448348.rc2403856535@nixpkgs.nixlore.dev>
References: <448348@nixpkgs.nixlore.dev> <448348.rc2403856535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448348#discussion_r2403861915
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -127,7 +127,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [sx](https://github.com/earnestly/sx), a simple alternative to both xinit and startx for starting a Xorg server. Available as [services.xserver.displayManager.sx](#opt-services.xserver.displayManager.sx.enable)
>  
> -- [postfixadmin](https://postfixadmin.sourceforge.io/), a web based virtual user administration interface for Postfix mail servers. Available as [postfixadmin](#opt-services.postfixadmin.enable).
> +- [postfixadmin](https://postfixadmin.sourceforge.io/), a web based virtual user administration interface for Postfix mail servers.

Because the module got removed and thus the links to the option's docs don't exist anymore. Without this, the manual wouldn't build at all.
