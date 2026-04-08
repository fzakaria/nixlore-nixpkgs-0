From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Wed, 08 Apr 2026 18:02:44 +0000
Message-ID: <495731.rc3053233400@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3048347004@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3048347004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3053233400
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,453 @@
> [...]
> +            type = nullOr (submodule {
> +              options = {
> +                root_dir = mkOption {
> +                  type = nullOr path;
> +                  default = null;
> +                  description = ''
> +                    Root downloads directory used to check for orphaned files, noHL, and remove unregistered.
> +                    This directory is where you place all your downloads.

Oh, I get it, you meant the list in the description. I was thinking of a [] list. Fixed.
