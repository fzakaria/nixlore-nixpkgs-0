From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Wed, 08 Apr 2026 07:42:11 +0000
Message-ID: <495731.rc3049861009@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3048345567@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3048345567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3049861009
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,453 @@
> [...]
> +                root_dir = mkOption {
> +                  type = nullOr path;
> +                  default = null;
> +                  description = ''
> +                    Root downloads directory used to check for orphaned files, noHL, and remove unregistered.
> +                    This directory is where you place all your downloads.
> +                    This will need to be how qB views the directory where it places the downloads.
> +                    This is required if you're using qbit-manage and/or qBittorrent within a container.

Removed this line since it means docker container and people using this module will probably be running both through nix
