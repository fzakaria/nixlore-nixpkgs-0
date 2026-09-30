From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {tcl,tk}-9_1: init at 9.1.0
Date: Wed, 30 Sep 2026 12:15:41 +0000
Message-ID: <568567.c5911113163@nixpkgs.nixlore.dev>
In-Reply-To: <568567@nixpkgs.nixlore.dev>
References: <568567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568567#issuecomment-5911113163
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Attribute `tcl-9_1` is a new top-level package using `callPackage ./pkgs/development/interpreters/tcl/9.1.nix { /* ... */ }`.
  Please define it in pkgs/by-name/tc/tcl-9_1/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-162)
> - Attribute `tk-9_1` is a new top-level package using `callPackage ./pkgs/development/libraries/tk/9.1.nix { /* ... */ }`.
  Please define it in pkgs/by-name/tk/tk-9_1/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-162)
> This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.

It's technically a new instance, but I think it's better to group it together with the other tcl/tk versions. If we want to move them to by-name we should move them all together.
