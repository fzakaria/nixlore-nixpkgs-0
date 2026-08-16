From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mango: 0.16.0 -> 0.16.1, swayfx-unwrapped: 0.5.3 -> 0.6, merge scenefx
Date: Sun, 16 Aug 2026 18:38:31 +0000
Message-ID: <552219.rc3792535293@nixpkgs.nixlore.dev>
In-Reply-To: <552219.patch.6565609a5342@nixpkgs.nixlore.dev>
References: <552219@nixpkgs.nixlore.dev> <552219.patch.6565609a5342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552219#discussion_r3792535293
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    wayland
> +    wayland-protocols
> +    wlroots_0_20
> +  ];
> +
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +
> +  meta = {

`meta.changelog` attribute got removed
