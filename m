From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-media-player: init at 1.1.1
Date: Wed, 04 Mar 2026 00:35:16 +0000
Message-ID: <456584.rc2881191392@nixpkgs.nixlore.dev>
In-Reply-To: <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
References: <456584@nixpkgs.nixlore.dev> <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456584#discussion_r2881191392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-watcher-media-player/package.nix b/pkgs/by-name/aw/aw-watcher-media-player/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      package = aw-watcher-media-player;
> +      command = "aw-watcher-media-player --version";
> +    };
> +  };
> +
> +  postInstall = ''
> +    mkdir -p $out/share/$pname
> +    cp -R visualization $out/share/$pname/visualization

```suggestion
    mkdir -p $out/share/aw-watcher-media-player
    cp -R visualization $out/share/aw-watcher-media-player/visualization
```
