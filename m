From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Tue, 28 Apr 2026 18:59:51 +0000
Message-ID: <507139.c4338227971@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4338227971
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NIXPKGS_ALLOW_UNFREE=1 nix build "github:nixos/nixpkgs?ref=2ff9c783ebda94cbcb09defcce64a222deb725cd#lmstudio" --impure
>
> https://github.com/NixOS/nixpkgs/commit/2ff9c783ebda94cbcb09defcce64a222deb725cd worked for me well

Like @dzmitry-lahoda https://github.com/NixOS/nixpkgs/commit/2ff9c783ebda94cbcb09defcce64a222deb725cd also worked for me; LM Studio loads and inferences both with existing and new configuration (mv ~/.lmstudio ~/dot-lmstudio).   You can revert the PR to that commit (if it's not already merged).
