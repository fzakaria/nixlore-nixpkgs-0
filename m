From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Wed, 17 Dec 2025 17:41:42 +0000
Message-ID: <459002.rc2627982463@nixpkgs.nixlore.dev>
In-Reply-To: <459002.rc2626733303@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev> <459002.rc2626733303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#discussion_r2627982463
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
> @@ -90,29 +83,29 @@ bash.runCommand "${pname}-${version}"
> [...]
> -      missing install-sh mkinstalldirs
> -    # see libtool's 74c8993c178a1386ea5e2363a01d919738402f30
> -    sed -i 's/| \$NL2SP/| sort | $NL2SP/' ltmain.sh
> -    # alias makeinfo to true
> -    mkdir aliases
> -    ln -s ${coreutils}/bin/true aliases/makeinfo
> -    export PATH="$(pwd)/aliases/:$PATH"
> +      # Patch

Yeah, don't know what happened with the indentation on all of those codeblocks. Fixed all of em, thanks!

(This also has a side benefit of reducing the diff size, which is nice)
