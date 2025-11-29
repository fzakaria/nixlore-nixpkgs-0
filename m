From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Sat, 29 Nov 2025 11:06:12 +0000
Message-ID: <455933.rc2572956582@nixpkgs.nixlore.dev>
In-Reply-To: <455933.patch.de6b516d5b47@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev> <455933.patch.de6b516d5b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933#discussion_r2572956582
X-GitHub-Login: Aleksanaa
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

Checking these binaries exist are unrelated to functionality. Could you patch them out?
