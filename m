From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 12:28:10 +0000
Message-ID: <437197.rc2321932946@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2321915840@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2321915840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2321932946
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11476,6 +11476,8 @@ with pkgs;
>    emacs-nox = emacs30-nox;
>    emacs-pgtk = emacs30-pgtk;
>  
> +  emacsPackages = recurseIntoAttrs emacs.pkgs;

Why do we have to choose one from `recurseIntoAttrs` and `dontRecurseIntoAttrs`?  Isn't one of them is the default?
