From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 20:53:55 +0000
Message-ID: <537167.rc3501780765@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501738273@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501738273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3501780765
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -1,38 +1,85 @@
> [...]
> +#
> +# /home/runner/work/_temp/nixos-rebuild.aw8hzmq7/ssh-ea7c10de83787b1dec3f06ef20ee26b38c6bb0a5.x9MDykk4gmASsl3R
> +# |-------------- TMPDIR ----------------------|^|----------------- ssh-%C -----------------||---------------|
> +#                                               |                                                   |
> +#                                  Don't forget about this path                         SSH_CONTROL_PATH_SUFFIX_LENGTH
> +#                                     separator character!
> +#
> +MAX_TMPDIR_LENGTH = (

Done!
