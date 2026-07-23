From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Thu, 23 Jul 2026 15:07:13 +0000
Message-ID: <543347.c5060038897@nixpkgs.nixlore.dev>
In-Reply-To: <543347@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#issuecomment-5060038897
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is a vim diff contained in the emacs commit?
> 
> ```diff
> --- a/pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix
> +++ b/pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix
> @@ -7,7 +7,8 @@ vimUtils.buildVimPlugin {
>    pname = "b4-review-vim";
>    inherit (b4) version;
>  
> -  src = "${b4.src-misc}/misc/vim";
> +  src = b4.src-misc;
> +  sourceRoot = "${b4.src-misc.name}/misc/vim";
> ```
> 
> Other than that, the Emacs part looks good to me.

I guess git-absorb fixed up into the wrong one.
Fixed.
