From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.ghostel: 0.47 -> 0.48
Date: Thu, 30 Jul 2026 03:45:25 +0000
Message-ID: <547165.c5126171082@nixpkgs.nixlore.dev>
In-Reply-To: <547165@nixpkgs.nixlore.dev>
References: <547165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547165#issuecomment-5126171082
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but the canonical one is emacs.pkgs.*
> 
> No. I also do not think `emacs.pkgs.foo` is the canonical form, but it is much better than `emacsPackages.foo`, so I use it. Almost always, when I say `emacs.pkgs.foo`, I actually mean `emacs.pkgs.foo`, `emacs-pgtk.pkgs.foo`, `emacs-nox.pkgs.foo` and more.
> 
> > I’d rather we all use the same one, for the sake of consistency.
> 
> I do not tell PR authors to change from `emacsPackages.foo` to `emacs.pkgs.foo` because 1) it is a bit of nitpicking which can harm their PR experience and 2) I do not have enough energy to do that😅.
>

Sometimes I find Nixpkgs overwhelming, that’s why I’m always trying ways to simplify my mental model of it. Not just for me, but also thinking of prospective newcomers, who might feel perplexed when facing this complexity and variability. That’s my motivation. Not trying to be dogmatic, just trying to find a simpler way. But from what you are explaining, it is not clear-cut which one that might be.

Thanks for the enlightening, @jian-lin.
