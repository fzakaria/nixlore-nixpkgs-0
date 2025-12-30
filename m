From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lander: init at 0-unstable-2022-08-20
Date: Tue, 30 Dec 2025 07:55:48 +0000
Message-ID: <446676.rc2652452166@nixpkgs.nixlore.dev>
In-Reply-To: <446676.rc2651994269@nixpkgs.nixlore.dev>
References: <446676@nixpkgs.nixlore.dev> <446676.rc2651994269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446676#discussion_r2652452166
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lander/package.nix b/pkgs/by-name/la/lander/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = {
> +    description = "Classic curses-based lunar lander arcade game";
> +    homepage = "https://github.com/staceycampbell/lander";
> +    license = lib.licenses.gpl2Only;
> +    mainProgram = "lander";
> +    platforms = lib.platforms.unix;
> +  };

Is declaring maintainers mandatory? I think I assumed it's not and for some packages I did not.
