From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Sat, 18 Jul 2026 16:56:41 +0000
Message-ID: <543118.rc3608785618@nixpkgs.nixlore.dev>
In-Reply-To: <543118.rc3607574736@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev> <543118.rc3607574736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#discussion_r3608785618
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  libedit,
> +  libxml2,
> +  boost,
> +  glibcLocales,
> +}:
> +
> +let
> +  llvmPackages = llvmPackages_22;

We can simplify this down to something like "jank relies on LLVM 22 minimum, due its cutting edge usage of the Clang/LLVM JIT runtime and the fixes needed for jank to work."
