From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Wed, 15 Oct 2025 16:19:08 +0000
Message-ID: <452097.rc2433234633@nixpkgs.nixlore.dev>
In-Reply-To: <452097.rc2431249015@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev> <452097.rc2431249015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#discussion_r2433234633
X-GitHub-Login: yzhou216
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

It's just a style choice.  If the executable name remains the same, it makes more sense to specify the target directory instead, rather than typing out the same name twice.
