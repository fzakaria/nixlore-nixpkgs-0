From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.gem: add structuredAttrs support
Date: Mon, 09 Feb 2026 09:29:45 +0000
Message-ID: <472390.rc2781566699@nixpkgs.nixlore.dev>
In-Reply-To: <472390.rc2669867781@nixpkgs.nixlore.dev>
References: <472390@nixpkgs.nixlore.dev> <472390.rc2669867781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472390#discussion_r2781566699
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -256,7 +260,7 @@ lib.makeOverridable (
>                --backtrace \
>                --no-env-shebang \
>                ${documentFlag} \
> -              $gempkg $gemFlags -- $buildFlags

> What is up with `$gemFlags` by the way? It is referenced nowhere else in `nixpkgs` (`git grep -i gemflags`).

I believe its last usage was dropped in #14027 - I'd say we can remove `gemFlags`.
