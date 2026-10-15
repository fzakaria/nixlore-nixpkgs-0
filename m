From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Thu, 15 Oct 2026 14:44:11 +0000
Message-ID: <574139.rc4284441674@nixpkgs.nixlore.dev>
In-Reply-To: <574139.rc4282544687@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev> <574139.rc4282544687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#discussion_r4284441674
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "Desktop client for the Epic Games Store";
> +    homepage = "https://launcher.epicgames.com/";
> +    license = lib.licenses.unfree;
> +    maintainers = [ ];

Added myself to the maintainer list in the first commit
