From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.aeneas: init at 2026.06.12
Date: Fri, 12 Jun 2026 19:37:57 +0000
Message-ID: <530999.rc3405821011@nixpkgs.nixlore.dev>
In-Reply-To: <530999.patch.be1266bb43fc@nixpkgs.nixlore.dev>
References: <530999@nixpkgs.nixlore.dev> <530999.patch.be1266bb43fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530999#discussion_r3405821011
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/name_matcher_parser/default.nix b/pkgs/development/ocaml-modules/name_matcher_parser/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ppx_deriving
> +    visitors
> +    zarith
> +  ];
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=unstable" ];
> +  };

probably not needed because update is dependent on charon
