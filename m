From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Tue, 25 Aug 2026 06:16:42 +0000
Message-ID: <556299.rc3850061948@nixpkgs.nixlore.dev>
In-Reply-To: <556299.patch.b4dc1e199d1b@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev> <556299.patch.b4dc1e199d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#discussion_r3850061948
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8450,11 +8450,6 @@ with pkgs;
>      emacs31-nox
>      emacs31-pgtk
>  
> -    emacs30
> -    emacs30-gtk3
> -    emacs30-nox
> -    emacs30-pgtk

Since we are removing Emacs 30, [this][1] can also be removed.

[1]: https://github.com/NixOS/nixpkgs/blob/88d86cf37ae22ea962b5b7fcc9a76fd4329a6716/pkgs/applications/editors/emacs/build-support/elpa2nix.el#L4-L12
