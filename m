From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.gem: add structuredAttrs support
Date: Sat, 21 Feb 2026 12:37:04 +0000
Message-ID: <472390.rc2836148358@nixpkgs.nixlore.dev>
In-Reply-To: <472390.rc2669867781@nixpkgs.nixlore.dev>
References: <472390@nixpkgs.nixlore.dev> <472390.rc2669867781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472390#discussion_r2836148358
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -256,7 +260,7 @@ lib.makeOverridable (
>                --backtrace \
>                --no-env-shebang \
>                ${documentFlag} \
> -              $gempkg $gemFlags -- $buildFlags

Rebased, dropped `gemFlags`.
