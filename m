From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sessiond: init at 0.1.1
Date: Sat, 01 Aug 2026 13:05:26 +0000
Message-ID: <546074.rc3695661427@nixpkgs.nixlore.dev>
In-Reply-To: <546074.patch.1d838ddcdade@nixpkgs.nixlore.dev>
References: <546074@nixpkgs.nixlore.dev> <546074.patch.1d838ddcdade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546074#discussion_r3695661427
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sessiond/package.nix b/pkgs/by-name/se/sessiond/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    install -Dm644 data/dbus-1/system.d/org.freedesktop.ConsoleKit.conf \
> +      $out/share/dbus-1/system.d/org.freedesktop.ConsoleKit.conf
> +  '';
> +
> +  meta = {
> +    description = "Session and seat management daemon";
> +    homepage = "https://tangled.org/r0chd.pl/sessiond";
> +    license = lib.licenses.gpl3;

ah just realized... this is the old way, deprecated now... needs to be either `gpl3Only` or `gpl3Plus`

after that all good for a merge! thanks
