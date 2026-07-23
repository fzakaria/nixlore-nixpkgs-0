From: "linusammon" <linusammon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia: init at 5.0.0-beta.4
Date: Thu, 23 Jul 2026 17:51:54 +0000
Message-ID: <544908.rc3640233259@nixpkgs.nixlore.dev>
In-Reply-To: <544908.patch.9cb11c26a2fc@nixpkgs.nixlore.dev>
References: <544908@nixpkgs.nixlore.dev> <544908.patch.9cb11c26a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544908#discussion_r3640233259
X-GitHub-Login: linusammon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    wayland
> +    wayland-protocols
> +    wireplumber
> +  ];
> +
> +  mesonBuildType = "release";
> +
> +  mesonFlags = [ (lib.mesonBool "native_optimizations" false) ];

Is this needed at all, given that the option is opt-in?
