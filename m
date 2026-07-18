From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Sat, 18 Jul 2026 17:02:29 +0000
Message-ID: <543118.rc3608794678@nixpkgs.nixlore.dev>
In-Reply-To: <543118.rc3607574736@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev> <543118.rc3607574736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#discussion_r3608794678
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

Oh, I just saw your "Use LLVM 22 since it's the first LLVM version has all of jank's required changes upstreamed. Few performance regressions expected to be fixed in LLVM 23". That works perfectly fine. Also calls out the intention to hop onto 23 ASAP, due to the perf regressions in 22. :+1:
