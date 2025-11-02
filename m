From: "alch-emi" <alch-emi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zatackax: init at 1.1.0
Date: Sun, 02 Nov 2025 13:34:18 +0000
Message-ID: <457599.rc2484817751@nixpkgs.nixlore.dev>
In-Reply-To: <457599.rc2484282311@nixpkgs.nixlore.dev>
References: <457599@nixpkgs.nixlore.dev> <457599.rc2484282311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457599#discussion_r2484817751
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zatackax/package.nix b/pkgs/by-name/za/zatackax/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    SDL_mixer
> +    SDL_ttf
> +    SDL_image
> +    SDL
> +    autoreconfHook
> +  ];

Thank you for the recommendations and the easy to follow explanations!  I'm still learning and this kind of feedback helps a lot, so I appreciate it!

I've implemented your suggestions and force-pushed
