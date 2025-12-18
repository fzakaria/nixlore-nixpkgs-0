From: "spacedentist" <spacedentist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Thu, 18 Dec 2025 10:34:11 +0000
Message-ID: <470084.rc2630480928@nixpkgs.nixlore.dev>
In-Reply-To: <470084.rc2620603458@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.rc2620603458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2630480928
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    wl-clipboard
> +    imagemagick
> +    wget
> +    python3
> +  ]
> +  ++ lib.optionals (stdenvNoCC.hostPlatform.system == "x86_64-linux") [
> +    gpu-screen-recorder
> +  ];

That's also easy to do. And Waybar is somewhat comparable in function, so it's a good precedent. I'll put something together...
