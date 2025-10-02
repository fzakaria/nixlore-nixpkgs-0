From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts-mod-vault: init at 1.3.0
Date: Thu, 02 Oct 2025 04:38:11 +0000
Message-ID: <447885.rc2396793775@nixpkgs.nixlore.dev>
In-Reply-To: <447885.patch.b48e11d14084@nixpkgs.nixlore.dev>
References: <447885@nixpkgs.nixlore.dev> <447885.patch.b48e11d14084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447885#discussion_r2396793775
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  desktopItem = makeDesktopItem {
> +    name = "tts-mod-vault";
> +    exec = "tts-mod-vault";
> +    icon = icon;

...and reference it by name
```suggestion
    icon = "tts-mod-vault";
```
