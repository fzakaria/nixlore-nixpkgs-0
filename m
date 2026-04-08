From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Wed, 08 Apr 2026 07:42:42 +0000
Message-ID: <495731.rc3049863472@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3048349272@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3048349272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3049863472
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,453 @@
> [...]
> +                    Path of docker host mapping of root_dir, this must be set if you're running qbit-manage locally (not required if running qbit-manage in a container) and qBittorrent/cross_seed is in a docker.
> +                    Essentially this is where your downloads are being kept on the host.
> +                  '';
> +                };
> +
> +                recycle_bin = mkOption {
> +                  type = nullOr path;
> +                  default = null;

I have instead removed that line from the text since the option remote_dir is removed since we are running qbittorrent through nix
