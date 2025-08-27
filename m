From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Wed, 27 Aug 2025 16:46:08 +0000
Message-ID: <436020.c3228968685@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3228968685
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hit `nixos-unstable` and broke [emacs-overlay](https://github.com/nix-community/emacs-overlay/blob/master/overlays/emacs.nix).

Can we please coordinate these changes a bit better? This is far from the first time I've had to pin nixpkgs because of a minor build improvement to the emacs derivation.
