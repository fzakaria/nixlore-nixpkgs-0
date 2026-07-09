From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Thu, 09 Jul 2026 12:44:44 +0000
Message-ID: <528966.rc3551649314@nixpkgs.nixlore.dev>
In-Reply-To: <528966.patch.99e6077e3c39@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev> <528966.patch.99e6077e3c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#discussion_r3551649314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traceway-cli/package.nix b/pkgs/by-name/tr/traceway-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

This should be gated behind an canExecute like other programs do.
