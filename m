From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 05:30:38 +0000
Message-ID: <552866.rc3791023254@nixpkgs.nixlore.dev>
In-Reply-To: <552866.rc3790998272@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.rc3790998272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3791023254
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
> @@ -147,10 +147,6 @@ lib.makeScope pkgs'.newScope (
>          # EXWM is not tagged very often, prefer it from elpa devel.
>          inherit (elpaDevelPackages) exwm;
>  
> -        # Telega uploads packages incompatible with stable tdlib to melpa
> -        # Prefer the one from melpa stable
> -        inherit (melpaStablePackages) telega;

@DzmingLi's LLM says tdlib is too new for melpaStablePackages.telega

> Stable 0.8.3 declares TDLib 1.8.0 as both its minimum and
maximum, while nixpkgs provides 1.8.66.

I just checked that is true.
