From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Thu, 07 May 2026 16:20:09 +0000
Message-ID: <507139.c4398930451@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4398930451
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay @rcambrj @deftdawg assuming I didn't make a total dog's breakfast of the git here, I _think_ we should be set. One last tire kick?

Worked for me, launched and was able to inference: 
> NIXPKGS_ALLOW_UNFREE=1 nix build "github:nixos/nixpkgs?ref=62a495430046ed6326b8a5ae108eb415b4de3168#lmstudio" --impure

Merge it! 🚀
