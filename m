From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Wed, 08 Apr 2026 07:43:15 +0000
Message-ID: <495731.rc3049866067@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3048350857@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3048350857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3049866067
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,453 @@
> [...]
> +                };
> +
> +                orphaned_dir = mkOption {
> +                  type = nullOr path;
> +                  default = null;
> +                  description = ''
> +                    Path of the Orphaned Directory folder.
> +                    Default location is set to remote_dir/orphaned_data.

Removed that line from the description since remote_dir option is removed
