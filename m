From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedoom: init at 0.13.0
Date: Tue, 03 Mar 2026 09:32:41 +0000
Message-ID: <494611.rc2877132320@nixpkgs.nixlore.dev>
In-Reply-To: <494611.patch.81ab35b8e7f9@nixpkgs.nixlore.dev>
References: <494611@nixpkgs.nixlore.dev> <494611.patch.81ab35b8e7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494611#discussion_r2877132320
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedoom/package.nix b/pkgs/by-name/fr/freedoom/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  meta = {
> +    description = "Game based on the Doom engine";
> +    longDescription = ''
> +      Freedoom is a complete, free content first person shooter game,
> +      based on the Doom engine.
> +
> +      Freedoom is not a program - rather, it consists of the levels,
> +      artwork, sound effects and music that make up the game.  To play

```suggestion
      artwork, sound effects and music that make up the game. To play
```

Nit: I don't think the double space in the description is required.
