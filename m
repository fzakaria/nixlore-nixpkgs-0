From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Tue, 10 Mar 2026 16:40:35 +0000
Message-ID: <495637.rc2913050665@nixpkgs.nixlore.dev>
In-Reply-To: <495637.rc2910919254@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.rc2910919254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2913050665
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    devpi-common
> +    devpi-server
> +    docutils
> +    pygments
> +    pyramid
> +    pyramid-chameleon
> +    readme-renderer
> +    readme-renderer.optional-dependencies.md

Good catch! I didn't know this nuance.
