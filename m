From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 14:04:59 +0000
Message-ID: <437197.rc2322306464@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2322306464
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -827,7 +827,6 @@ mapAliases {
>    emacsMacport = emacs-macport; # Added 2023-08-10
>    emacsNativeComp = emacs; # Added 2022-06-08
>    emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
> -  emacsPackages = emacs.pkgs; # Added 2025-03-02

> I'd argue it doesn't matter whether the search results will show `emacsPackages` or `emacs.pkgs`

Agreed.

> emacsPackages being an alias and deprecated is the odd one out here

I do not follow the logic here.  How does "it doesn't matter whether the search results will show `emacsPackages` or `emacs.pkgs`" lead to "emacsPackages being an alias and deprecated is the odd one"?

Being included in the search results has nothing to do with being deprecated or not, I think.  `emacs.pkgs` cannot be included in the search result, it has to be something else.  But `emacs.pkgs.withPackages (ps: [ ])` is the interface, `emacsPackages` or something else is not.
