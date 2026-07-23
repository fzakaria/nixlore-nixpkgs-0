From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia: init at 5.0.0-beta.4
Date: Thu, 23 Jul 2026 18:00:22 +0000
Message-ID: <544908.rc3640283170@nixpkgs.nixlore.dev>
In-Reply-To: <544908.rc3640233259@nixpkgs.nixlore.dev>
References: <544908@nixpkgs.nixlore.dev> <544908.rc3640233259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544908#discussion_r3640283170
X-GitHub-Login: samiser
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

good point, i'll remove it. for context beta 4 released while i was making the package which added that option, hence me missing it initially. will remove now.
