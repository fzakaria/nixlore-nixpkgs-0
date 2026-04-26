From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Sun, 26 Apr 2026 03:43:17 +0000
Message-ID: <513522.rc3142937897@nixpkgs.nixlore.dev>
In-Reply-To: <513522.patch.9c805854bcb7@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev> <513522.patch.9c805854bcb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#discussion_r3142937897
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      With it, you can easily write toki pona's sitelen pona glyphs
> +      Simply type your words in latin characters, and they'll be changed into sitelen pona
> +    '';
> +    homepage = "https://github.com/Toastberries/fcitx5-sitelen-pona";
> +    changelog = "https://github.com/Toastberries/fcitx5-sitelen-pona/releases/tag/v${version}";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ssnoer ];

```suggestion
    maintainers = with lib.maintainers; [ ssnoer ];
```
