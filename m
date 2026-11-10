From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Tue, 10 Nov 2026 01:42:12 +0000
Message-ID: <580999.rc4520167793@nixpkgs.nixlore.dev>
In-Reply-To: <580999.rc4519839834@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev> <580999.rc4519839834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#discussion_r4520167793
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horizon-launcher/package.nix b/pkgs/by-name/ho/horizon-launcher/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      install -Dm755 target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/horizon-launcher $out/bin/horizon-launcher
> +
> +      mkdir -p $out/share/icons
> +      cp -r packaging/icons/hicolor $out/share/icons/
> +      install -Dm644 -t $out/share/applications packaging/linux/horizon-launcher.desktop

With NoDisplay i think it's good :)
