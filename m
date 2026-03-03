From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caido: split into caido-cli and caido-desktop
Date: Tue, 03 Mar 2026 17:35:34 +0000
Message-ID: <492185.c3992563914@nixpkgs.nixlore.dev>
In-Reply-To: <492185@nixpkgs.nixlore.dev>
References: <492185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492185#issuecomment-3992563914
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

To clarify my perspective, the Burp comparison is concerned with the separation of packages based on licenses and features, whereas this separation is based on dependencies.

Bloat is added needlessly when a headless server is forced to run the backend with Electron and extensive GUI dependencies. Separating them adheres to standard Nixpkgs conventions, just as [bitwarden-cli](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/bi/bitwarden-cli/package.nix) and [bitwarden-desktop](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/bi/bitwarden-desktop/package.nix) or [joplin-cli](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/jo/joplin-cli/package.nix) and [joplin-desktop](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/jo/joplin-desktop/package.nix) are separated.

You brought up the support component, and that is exactly why I added myself as a maintainer: I am totally dedicated to keeping both of these packages up to date going forward! Please tell me if we are good to go.
