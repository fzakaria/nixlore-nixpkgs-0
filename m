From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Fri, 15 Aug 2025 13:47:15 +0000
Message-ID: <433895.rc2279023813@nixpkgs.nixlore.dev>
In-Reply-To: <433895.rc2278762396@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.rc2278762396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2279023813
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    gtk4
> +    libadwaita
> +    openssl
> +    rustPlatform.bindgenHook
> +    polkit
> +  ];
> +
> +  propagatedUserEnvPkgs = [ polkit ];

The thing is, we made module at https://github.com/NixOS/nixpkgs/pull/393835 back then and this app is sort of optional for NixOS users. However, we were planning to ship service module and GUI app altogether in our NixOS based distribution: https://github.com/xinux-org/modules/blob/f2277186b3a97cc1080dc6197c36bfa38fac31c1/modules/nixos/xinux/default.nix#L58-L63
