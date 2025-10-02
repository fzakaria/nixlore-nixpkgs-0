From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts-mod-vault: init at 1.3.0
Date: Thu, 02 Oct 2025 19:16:40 +0000
Message-ID: <447885.rc2399839361@nixpkgs.nixlore.dev>
In-Reply-To: <447885.patch.b48e11d14084@nixpkgs.nixlore.dev>
References: <447885@nixpkgs.nixlore.dev> <447885.patch.b48e11d14084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447885#discussion_r2399839361
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      categories = [ "Utility" ];
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ copyDesktopItems ];
> +
> +  postInstall = ''
> +    install -m 444 -D assets/icon/tts_mod_vault_icon.png $out/share/icons/hicolor/512x512/apps/tts-mod-vault.png

this icon is 1024x1024, not 512x512
```suggestion
    install -m 444 -D assets/icon/tts_mod_vault_icon.png $out/share/icons/hicolor/1024x1024/apps/tts-mod-vault.png
```
