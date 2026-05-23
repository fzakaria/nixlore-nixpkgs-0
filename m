From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 23 May 2026 21:13:16 +0000
Message-ID: <461881.rc3293489151@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3293489151
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    homepage = "https://polymc.org/";
> +    downloadPage = "https://polymc.org/download/";
> +    changelog = "https://github.com/PolyMC/PolyMC/releases";
> +    description = "A free, open source launcher for Minecraft";
> +    longDescription = ''
> +      Allows you to have multiple, separate instances of Minecraft (each with
> +      their own mods, texture packs, saves, etc) and helps you manage them and
> +      their associated options with a simple interface.

Please try to stick to [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) in markdown docs


```suggestion
      Allows you to have multiple, separate instances of Minecraft (each with their own mods, texture packs, saves, etc) and helps you manage them and their associated options with a simple interface.
```

In this case, that highlights that the sentence itself is probably a bit too long, and should be broken up a for ligibility.


An example or breaking up into multiple sentences:

```suggestion
      Allows you to have multiple, separate instances of Minecraft.
      Each instance with its own mods, texture packs, saves, etc.
      Helps you to manage instances and their associated options with a simple interface.
```
