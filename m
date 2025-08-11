From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Mon, 11 Aug 2025 13:58:20 +0000
Message-ID: <429463.rc2266864945@nixpkgs.nixlore.dev>
In-Reply-To: <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev> <429463.patch.7db71df6a353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#discussion_r2266864945
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    install -Dm444 src/deb/filius32.png $out/share/icons/hicolor/80x56/mimetypes/filius.png
> +    install -Dm444 src/deb/filius32.png $out/share/icons/hicolor/80x56/apps/filius.png
> +
> +    mkdir -p $out/share/man/man1/
> +    cp src/deb/filius.1 $out/share/man/man1/
> +
> +    mkdir -p $out/share/applications
> +    cp src/deb/filius.desktop $out/share/applications/

```suggestion
    mkdir -p $out/share/{man/man1,applications}
    cp src/deb/filius.1 $out/share/man/man1/
    cp src/deb/filius.desktop $out/share/applications/
```

nitpick
