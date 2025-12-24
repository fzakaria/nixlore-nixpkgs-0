From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: init at 0.2.0
Date: Wed, 24 Dec 2025 09:47:23 +0000
Message-ID: <473806.rc2645288546@nixpkgs.nixlore.dev>
In-Reply-To: <473806.rc2645218373@nixpkgs.nixlore.dev>
References: <473806@nixpkgs.nixlore.dev> <473806.rc2645218373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473806#discussion_r2645288546
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  patches = [ ./use-tagged-newt-and-olm.patch ];
> +
> +  vendorHash = "sha256-7LPnmbrIgWV5p4KCHfVVljRvadtZfg2FwLWIE/m3pi4=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];

OK, running the version check required $HOME to be defined, so I left it in the exported env vars for that phase.
