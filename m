From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.ankimon: init at 1.288
Date: Fri, 08 Aug 2025 18:09:36 +0000
Message-ID: <430281.rc2263714597@nixpkgs.nixlore.dev>
In-Reply-To: <430281.patch.12dca7ac030e@nixpkgs.nixlore.dev>
References: <430281@nixpkgs.nixlore.dev> <430281.patch.12dca7ac030e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430281#discussion_r2263714597
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/ankimon/default.nix b/pkgs/games/anki/addons/ankimon/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "Unlucky-Life";
> +    repo = "ankimon";
> +    tag = finalAttrs.version;
> +    hash = "sha256-PPTmZpxeBv0zb8wbxLEozDdRJG+eYjMqGyx8y5na1MQ=";
> +  };
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Ankimon is a Anki Addon to Gamify your learning experience";

```suggestion
    description = "Anki Addon to Gamify your learning experience";
```
Not start with the package name
