From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrix: init at 2.5
Date: Sun, 23 Nov 2025 16:25:00 +0000
Message-ID: <446648.rc2554185623@nixpkgs.nixlore.dev>
In-Reply-To: <446648.rc2519201927@nixpkgs.nixlore.dev>
References: <446648@nixpkgs.nixlore.dev> <446648.rc2519201927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446648#discussion_r2554185623
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrix/package.nix b/pkgs/by-name/te/tetrix/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = "-include ${./cuserid_compat.h}";
> +
> +  buildFlags = [
> +    "tetrix"
> +    "tetrix.6"
> +  ];
> +
> +  # Fix typo in man page name

hmm i don't use gitlab. i'll let the owner know via email.
