From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenpower: unstable-2025-12-20 -> 0.2.0-unstable-2026-06-30
Date: Tue, 07 Jul 2026 16:49:40 +0000
Message-ID: <539330.c4906219071@nixpkgs.nixlore.dev>
In-Reply-To: <539330@nixpkgs.nixlore.dev>
References: <539330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539330#issuecomment-4906219071
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, updating the package needs the `linuxPackages.` prefix because it's not a regular top-level package.

- I ran this to update,
  ```fish
  nix-shell maintainers/scripts/update.nix \
    --argstr skip-prompt true \
    --argstr package linuxPackages.zenpower
  ```
  
- Tweaked the version
  
- And verified the build with,

  ```fish
  nix-build \
    --verbose \
    --attr linuxPackages.zenpower
  ```
