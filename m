From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs nongnu packages: Nonexisting revision
Date: Sun, 24 Aug 2025 18:26:40 +0000
Message-ID: <436534.c3218287726@nixpkgs.nixlore.dev>
In-Reply-To: <436534@nixpkgs.nixlore.dev>
References: <436534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436534#issuecomment-3218287726
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!

This is a known issue and has been reported in https://github.com/nix-community/emacs-overlay/issues/499.  Let's track it here in Nixpkgs.

The minimal reproducer is to build `emacs.pkgs.ws-butler.src` in nixos-25.05.

I have done some [investigation](https://github.com/nix-community/emacs-overlay/issues/499#issuecomment-3011918714).

A few quick fixes are mentioned in https://github.com/nix-community/emacs-overlay/issues/499.  You can use one to fix this issue locally.
