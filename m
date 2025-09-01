From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim: desktop entry is broken when trying to open files in graphical file manager
Date: Mon, 01 Sep 2025 12:44:22 +0000
Message-ID: <438730.c3242224134@nixpkgs.nixlore.dev>
In-Reply-To: <438730@nixpkgs.nixlore.dev>
References: <438730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438730#issuecomment-3242224134
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's simply not the case. Building `neovim` from `nixos-unstable` or `nixos-25.05` does not have quotes around the arg in the desktop file.

> * 25.05.20250525.7c43f08

That says your system is built from a nixpkgs commit from 2025... on May 25.

So, update your channels or flake inputs or whatever, and rebuild. And make sure you're updating at least every 1-2 weeks to especially get security updates.
