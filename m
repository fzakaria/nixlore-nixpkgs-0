From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonscraper: init at 1.5.13
Date: Sat, 29 Aug 2026 17:17:39 +0000
Message-ID: <556971.rc3887189500@nixpkgs.nixlore.dev>
In-Reply-To: <556971.patch.5716d3963056@nixpkgs.nixlore.dev>
References: <556971@nixpkgs.nixlore.dev> <556971.patch.5716d3963056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556971#discussion_r3887189500
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonscraper/package.nix b/pkgs/by-name/mo/moonscraper/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    cp -r 'Custom Resources' "$out/share/moonscraper/custom-resources"
> +
> +    install -Dm644 "$desktopItem/share/applications/moonscraper.desktop" "$out/share/applications/moonscraper.desktop"
> +
> +    mkdir -p "$out/share/icons/hicolor/128x128/apps"
> +
> +    ln -s "$out/share/moonscraper/data" "$out/libexec/moonscraper/Moonscraper Chart Editor_Data"
> +    ln -s "$out/share/moonscraper/config" "$out/libexec/moonscraper/Config"

```suggestion
ln -s Config "$out/share/moonscraper/config"
```

et c.?
