From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi-ffmpeg-codecs: fixes
Date: Sat, 25 Jul 2026 00:10:07 +0000
Message-ID: <544617.rc3648836237@nixpkgs.nixlore.dev>
In-Reply-To: <544617.rc3638860929@nixpkgs.nixlore.dev>
References: <544617@nixpkgs.nixlore.dev> <544617.rc3638860929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544617#discussion_r3648836237
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/update.sh
> @@ -1,44 +1,63 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p common-updater-scripts coreutils gnugrep jq squashfsTools
> +#!nix-shell -i bash -p gawk common-updater-scripts coreutils jq squashfsTools
> +
> +# CHANGELOG:
> +# - 2026-07-21: JSON no longer contains version information. Extract it from the .snap file.

Okay, I removed it.
