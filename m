From: "zzzealed" <zzzealed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.playlist-dir-conf: init at 0-unstable-2026-04-02
Date: Fri, 03 Apr 2026 09:06:49 +0000
Message-ID: <506144.rc3032099683@nixpkgs.nixlore.dev>
In-Reply-To: <506144.rc3032034135@nixpkgs.nixlore.dev>
References: <506144@nixpkgs.nixlore.dev> <506144.rc3032034135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506144#discussion_r3032099683
X-GitHub-Login: zzzealed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/scripts/playlist-dir-conf.nix b/pkgs/by-name/mp/mpv/scripts/playlist-dir-conf.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "mpv-playlist-dir-conf";
> +    rev = "aac34c612a1ded93abf9234cf78be05acbce9b95";
> +    sha256 = "sha256-lbaJ3WsEPxigrUFzS/ip6d6cfGT5bMDOFdYF+yIxIWE=";
> +  };
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "MPV script that loads a mpv.conf from the directory of the playlist, extending `--use-filedir-conf` behavior to work with playlists.";

Okay thanks. Something like: [7f2fd3d](https://github.com/NixOS/nixpkgs/pull/506144/commits/7f2fd3d188c7024e636c511cbbf513508b5ab92c)?
