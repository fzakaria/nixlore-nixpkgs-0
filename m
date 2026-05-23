From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 23 May 2026 21:23:28 +0000
Message-ID: <461881.rc3293499422@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3293499422
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +/*
> +    Feel free to override msaRequired to `false' on your machine, as
> +    it's intended to NOT require an account to use the launcher.
> +
> +    It's set to true by default so (mostly) nobody complains about "muh piracy",
> +    as if you couldn't just avoid any form of DRM by executing the .jar file directly.
> +
> +    You're paying to play on Mojang authenticated servers, singleplayer is free.

Same feedback as the unwrapped package.

- https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3293479797
- https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3293480793
