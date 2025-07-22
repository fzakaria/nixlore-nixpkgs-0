From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypr*,aquamarine,xdg-desktop-portal-hyprland: build using gcc15
Date: Tue, 22 Jul 2025 11:30:29 +0000
Message-ID: <427418.c3102324430@nixpkgs.nixlore.dev>
In-Reply-To: <427418@nixpkgs.nixlore.dev>
References: <427418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427418#issuecomment-3102324430
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okie dokie.

Since some of the packages were using gcc14 directly from their package.nix, I decided to just revert all hypr* packages gcc14Stdenv back to stdenv, and override each one to use gcc15Stdenv in all-packages.nix.

Hopefully this clears everything up 🙏🏽
