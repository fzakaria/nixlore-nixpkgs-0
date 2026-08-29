From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonscraper: init at 1.5.13
Date: Sat, 29 Aug 2026 17:01:25 +0000
Message-ID: <556971.rc3887152369@nixpkgs.nixlore.dev>
In-Reply-To: <556971.patch.5716d3963056@nixpkgs.nixlore.dev>
References: <556971@nixpkgs.nixlore.dev> <556971.patch.5716d3963056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556971#discussion_r3887152369
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonscraper/package.nix b/pkgs/by-name/mo/moonscraper/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  SDL2,
> +  makeDesktopItem,
> +}: # heavily inspired by clonehero and yarg packages
> +# NOTE: we technically have the source for this and the PKGBUILD on github builds it from source
> +# This would require some magic with unityhub that doesn't yet exist in nixpkgs so I'll pass
> +let
> +  # Required because unity uses a hard-coded font path for legacy text boxes (similar to unityhub?)
> +  # avformat.58 is required from ffmpeg_4 when exporting tracks

```suggestion
```
