From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.14.2
Date: Mon, 10 Nov 2025 17:40:25 +0000
Message-ID: <459070.rc2511422447@nixpkgs.nixlore.dev>
In-Reply-To: <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
References: <459070@nixpkgs.nixlore.dev> <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459070#discussion_r2511422447
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251110174025.1-q0py-jmHdSil0kpXRhgbTU5JZXrTSCZmJJVWl6L0A@z>

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  meta = {
> +    description = "Game engine for high-performance cross-platform games";
> +    longDescription = ''
> +      Defold is a completely free to use game engine for development
> +      of desktop, mobile, console and web games.
> +    '';
> +    homepage = "https://www.defold.com";
> +    license = lib.licenses.defold;

Maybe would make more sense to just inline the license here, if it's only going to be used for this one package?
