From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Mon, 01 Dec 2025 08:05:06 +0000
Message-ID: <455933.rc2576034671@nixpkgs.nixlore.dev>
In-Reply-To: <455933.rc2572956582@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev> <455933.rc2572956582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933#discussion_r2576034671
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -5,33 +5,46 @@
> [...]
> +    coreutils
> +    fzf
> +    gnumake
> +    jujutsu
> +    makeWrapper
> +    pandoc
> +    python3
> +    unixtools.column

Updated, moved all unneeded build deps to the wrapper and patched out the preflight checks that were causing those to be needed at build time.
