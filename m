From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nbpreview and dependencies: init
Date: Mon, 25 May 2026 15:47:27 +0000
Message-ID: <523294.rc3298999017@nixpkgs.nixlore.dev>
In-Reply-To: <523294.patch.7a063af0b84f@nixpkgs.nixlore.dev>
References: <523294@nixpkgs.nixlore.dev> <523294.patch.7a063af0b84f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523294#discussion_r3298999017
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbpreview/default.nix b/pkgs/development/python-modules/nbpreview/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    term-image
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "pillow"
> +    "markdown-it-py"
> +    "typer"
> +    # "types-click"

Why is it commented out?
