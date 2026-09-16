From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilihud: init at 0.7.1
Date: Wed, 16 Sep 2026 08:08:47 +0000
Message-ID: <558704.rc4023856353@nixpkgs.nixlore.dev>
In-Reply-To: <558704.patch.23845e8e4ce6@nixpkgs.nixlore.dev>
References: <558704@nixpkgs.nixlore.dev> <558704.patch.23845e8e4ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704#discussion_r4023856353
X-GitHub-Login: Prince213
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

We already have meta.license so no need to add this.  If the project has multiple licenses, use a list in meta.license instead.
