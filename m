From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Thu, 18 Jun 2026 16:25:57 +0000
Message-ID: <513522.rc3437397261@nixpkgs.nixlore.dev>
In-Reply-To: <513522.patch.9c805854bcb7@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev> <513522.patch.9c805854bcb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#discussion_r3437397261
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    description = "IME using Fcitx5 for writing toki pona's sitelen pona glyphs";
> +    longDescription = ''
> +      This tool is an IME using Fcitx5
> +      With it, you can easily write toki pona's sitelen pona glyphs
> +      Simply type your words in latin characters, and they'll be changed into sitelen pona
> +    '';
> +    homepage = "https://github.com/Toastberries/fcitx5-sitelen-pona";
> +    changelog = "https://github.com/Toastberries/fcitx5-sitelen-pona/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/Toastberries/fcitx5-sitelen-pona/releases/tag/v${finalAttrs.version}";
```
