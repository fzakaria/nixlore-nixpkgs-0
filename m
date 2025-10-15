From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Wed, 15 Oct 2025 18:34:28 +0000
Message-ID: <452097.rc2433584202@nixpkgs.nixlore.dev>
In-Reply-To: <452097.rc2431249015@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev> <452097.rc2431249015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#discussion_r2433584202
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireminipro/package.nix b/pkgs/by-name/fi/fireminipro/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    minipro
> +    libxkbcommon
> +    mesa
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D fireminipro $out/bin/fireminipro

Style choices that are not in linters are subjective and hard for contributors to know. As a contributor I feel like I am constantly getting different users style choices. This really isn't directed at you I just feel a bit frustrated when trying to contribute. I've adjusted the install command.
