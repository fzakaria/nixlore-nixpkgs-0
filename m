From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: allow to explicitly close firewall without a warning
Date: Thu, 29 Jan 2026 11:36:18 +0000
Message-ID: <484995.rc2741212194@nixpkgs.nixlore.dev>
In-Reply-To: <484995.rc2741156695@nixpkgs.nixlore.dev>
References: <484995@nixpkgs.nixlore.dev> <484995.rc2741156695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484995#discussion_r2741212194
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -143,8 +143,8 @@ in
>        };
>  
>        openFirewall = lib.mkOption {
> -        type = lib.types.bool;
> -        default = false;

> Whatever is easiest for you seems good to me.

Done.
