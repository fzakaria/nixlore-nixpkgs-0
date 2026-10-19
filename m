From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php: 8.4 -> 8.5
Date: Mon, 19 Oct 2026 03:58:40 +0000
Message-ID: <575759.rc4310202352@nixpkgs.nixlore.dev>
In-Reply-To: <575759.patch.47ae95de36bc@nixpkgs.nixlore.dev>
References: <575759@nixpkgs.nixlore.dev> <575759.patch.47ae95de36bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575759#discussion_r4310202352
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4394,7 +4391,7 @@ with pkgs;
>    # PHP interpreters, packages and extensions.
>    #
>    # Set default PHP interpreter, extensions and packages
> -  php = php84;
> +  php = php85;

This should be in a separate commit: `php: php84 -> php85`.
