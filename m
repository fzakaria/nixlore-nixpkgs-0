From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.nethack: init
Date: Mon, 15 Sep 2025 00:56:36 +0000
Message-ID: <442997.rc2347695309@nixpkgs.nixlore.dev>
In-Reply-To: <442997.rc2347639570@nixpkgs.nixlore.dev>
References: <442997@nixpkgs.nixlore.dev> <442997.rc2347639570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442997#discussion_r2347695309
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix

I understand that manual packages introduce additional maintenance burden are reserved only for packages where tooling for (M)ELPA packages does not suffice—the reason I included it here was because it requires a somewhat bespoke build process that is tightly coupled to NetHack's own build process, but it does not belong with NetHack itself. If you think it's more idiomatic to put this in `melpa-overrides.nix` instead and fetch the source from MELPA, I'll close this PR.
