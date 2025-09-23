From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: init at 2.3.5
Date: Tue, 23 Sep 2025 11:53:05 +0000
Message-ID: <444393.rc2372055180@nixpkgs.nixlore.dev>
In-Reply-To: <444393.patch.d2d20b91c809@nixpkgs.nixlore.dev>
References: <444393@nixpkgs.nixlore.dev> <444393.patch.d2d20b91c809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444393#discussion_r2372055180
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "out"
> +    "dev"
> +    "lib"
> +  ];
> +
> +  meta = {
> +    description = "Lely core libraries";
> +    homepage = "https://opensource.lely.com/canopen/";

I'm unsure if this is the best homepage to choose. That website seems to focus primarily on the CANOpen tool, while this package if for the lely-core library.

Would [the repo](https://gitlab.com/lely_industries/lely-core) or [the docs](https://lely_industries.gitlab.io/lely-core/doxygen/) be a better homepage?

...Although: confusingly, CANOpen also describes itself as "a lely core library". So maybe this is all the same project and I'm just confused by their branding? If so I wonder whether it's better to use the repo name or the actual project name for our package name?
