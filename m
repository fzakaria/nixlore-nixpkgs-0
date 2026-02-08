From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.34.0 -> 0.37.0
Date: Sun, 08 Feb 2026 19:30:22 +0000
Message-ID: <484815.rc2779725227@nixpkgs.nixlore.dev>
In-Reply-To: <484815.rc2779235999@nixpkgs.nixlore.dev>
References: <484815@nixpkgs.nixlore.dev> <484815.rc2779235999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484815#discussion_r2779725227
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/nix-preflight.patch b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
> @@ -1,16 +1,16 @@
> [...]
> + 
>  -# == Jujutsu ==
> --__preflightish_require "0.34" jj --version --ignore-working-copy
> +-__preflightish_require "0.37" jj --version --ignore-working-copy
>  -
>  -# == fzf ==
> --__preflightish_require "0.65.2" fzf --version
> +-__preflightish_require "0.67.0" fzf --version

Done
