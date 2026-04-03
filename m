From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.playlist-dir-conf: init at 0-unstable-2026-04-02
Date: Fri, 03 Apr 2026 20:23:43 +0000
Message-ID: <506144.rc3034262965@nixpkgs.nixlore.dev>
In-Reply-To: <506144.patch.244ccc8f3f05@nixpkgs.nixlore.dev>
References: <506144@nixpkgs.nixlore.dev> <506144.patch.244ccc8f3f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506144#discussion_r3034262965
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/scripts/playlist-dir-conf.nix b/pkgs/by-name/mp/mpv/scripts/playlist-dir-conf.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-lbaJ3WsEPxigrUFzS/ip6d6cfGT5bMDOFdYF+yIxIWE=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "MPV script that loads a config from a playlists directory";
> +    longDescription = "MPV script that loads a mpv.conf from the directory of the playlist, extending `--use-filedir-conf` behavior to work with playlists";

```suggestion
    longDescription = ''
      MPV script that loads a mpv.conf from the directory of the
      playlist, extending `--use-filedir-conf` behavior to work with
      playlists
    '';
```
