From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Wed, 08 Apr 2026 07:42:58 +0000
Message-ID: <495731.rc3049864713@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3048349678@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3048349678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3049864713
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,453 @@
> [...]
> +                };
> +
> +                recycle_bin = mkOption {
> +                  type = nullOr path;
> +                  default = null;
> +                  description = ''
> +                    Path of the RecycleBin folder.
> +                    Default location is set to remote_dir/.RecycleBin.

Done.
