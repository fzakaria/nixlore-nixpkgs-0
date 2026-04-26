From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Sun, 26 Apr 2026 20:57:49 +0000
Message-ID: <513735.rc3144155838@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3144155838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-cli/default.nix b/pkgs/development/python-modules/unsloth-cli/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +            'exclude = [
> +        "images*",
> +        "tests*",
> +        "kernels/moe*",
> +        "studio.frontend.node_modules*",
> +    ]' \
> +            'include = ["unsloth_cli*"]'
> +  '';

At this level of complexity, we usually prefer vendoring a proper `.patch` file.
