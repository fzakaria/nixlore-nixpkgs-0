From: "MaximilianCF" <MaximilianCF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Tue, 11 Nov 2025 00:26:05 +0000
Message-ID: <459872.rc2512408025@nixpkgs.nixlore.dev>
In-Reply-To: <459872.rc2512379550@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.rc2512379550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2512408025
X-GitHub-Login: MaximilianCF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rovium/package.nix b/pkgs/by-name/ro/rovium/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    substituteInPlace usr/share/applications/rovium.desktop \
> +      --replace-fail "/opt/Rovium/rovium" "$out/bin/rovium"
> +
> +    install -D --mode=644 usr/share/applications/rovium.desktop \
> +      --target-directory=$out/share/applications
> +
> +    install -D --mode=644 usr/share/icons/hicolor/512x512/apps/rovium.png \
> +      --target-directory $out/share/icons/hicolor/512x512/apps

OK, I'll do the cleanup, commit and squash all commits. Thanks a lot...
