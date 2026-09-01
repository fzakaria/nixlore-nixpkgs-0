From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Tue, 01 Sep 2026 18:37:11 +0000
Message-ID: <495731.rc3907192650@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3658886703@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3658886703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3907192650
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,439 @@
> [...]
> +
> +                user = mkOption {
> +                  type = nullOr str;
> +                  description = "The user name of your qBittorrent webUI.";
> +                };
> +
> +                pass = mkOption {
> +                  type = nullOr (addCheck str (p: strings.hasPrefix "!ENV " p));

Done.
