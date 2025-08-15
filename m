From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Fri, 15 Aug 2025 10:28:52 +0000
Message-ID: <433895.rc2278762396@nixpkgs.nixlore.dev>
In-Reply-To: <433895.patch.ffb190df0e0c@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.patch.ffb190df0e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2278762396
X-GitHub-Login: yzhou216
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

If this derivation depends on `e-imzo`, perhaps it's a good idea to also add it to `propagatedUserEnvPkgs`, although I'm not sure if that would make this derivation `unfree`.
