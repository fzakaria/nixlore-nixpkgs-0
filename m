From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilihud: init at 0.7.1
Date: Wed, 16 Sep 2026 08:34:10 +0000
Message-ID: <558704.rc4024054179@nixpkgs.nixlore.dev>
In-Reply-To: <558704.rc4023856353@nixpkgs.nixlore.dev>
References: <558704@nixpkgs.nixlore.dev> <558704.rc4023856353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704#discussion_r4024054179
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilihud/package.nix b/pkgs/by-name/bi/bilihud/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm644 bilihud.desktop "$out/share/applications/bilihud.desktop"
> +    install -Dm644 src/bilihud/assets/icon.png \
> +      "$out/share/icons/hicolor/256x256/apps/bilihud.png"
> +    install -Dm644 LICENSE "$out/share/licenses/bilihud/LICENSE"
> +    install -Dm644 vendor/blivedm/LICENSE \
> +      "$out/share/licenses/bilihud/blivedm-LICENSE"

Dropped the license file installs — `meta.license` already covers it, and both bilihud and the bundled blivedm are MIT, so no list is needed.
