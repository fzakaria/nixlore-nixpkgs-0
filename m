From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circuit-artist: init at 1.0.5-unstable-2026-07-07
Date: Mon, 10 Aug 2026 16:20:36 +0000
Message-ID: <489787.rc3751325729@nixpkgs.nixlore.dev>
In-Reply-To: <489787.patch.3cc46d4625af@nixpkgs.nixlore.dev>
References: <489787@nixpkgs.nixlore.dev> <489787.patch.3cc46d4625af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489787#discussion_r3751325729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    # binary
> +    install -Dm755 -T "./build/ca" "$out/bin/circuit-artist"
> +
> +    # icons
> +    install -Dm444 -T "./assets/imgs/icon2.png" "$out/share/icons/hicolor/16x16/apps/circuit-artist.png"
> +    install -Dm444 -T "./assets/imgs/icon32.png" "$out/share/icons/hicolor/32x32/apps/circuit-artist.png"
> +
> +    # assets

```suggestion
```
