From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.modus-themes-exporter: init at 0-unstable-2026-04-24
Date: Tue, 07 Jul 2026 01:42:30 +0000
Message-ID: <539106.rc3533044702@nixpkgs.nixlore.dev>
In-Reply-To: <539106.rc3532968595@nixpkgs.nixlore.dev>
References: <539106@nixpkgs.nixlore.dev> <539106.rc3532968595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539106#discussion_r3533044702
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "protesilaos";
> +    repo = "modus-themes-exporter";
> +    rev = "a19c4b0f22d353afcd441fbbc6c0565858a86c9b";
> +    hash = "sha256-/PCCArQUV1uhhbOC3fqSuUkgDqc4+QlLubTtjx8/vGc=";
> +  };
> +
> +  packageRequires = [ modus-themes ];
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=HEAD" ]; };

`HEAD` works, I have been using in some of my packages, but I agree that the branch name should be better.
