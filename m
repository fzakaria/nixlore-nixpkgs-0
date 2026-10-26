From: "alexander-zierhut" <alexander-zierhut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_123: init at 12.3.4
Date: Mon, 26 Oct 2026 17:25:44 +0000
Message-ID: <534850.c6422810112@nixpkgs.nixlore.dev>
In-Reply-To: <534850@nixpkgs.nixlore.dev>
References: <534850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534850#issuecomment-6422810112
X-GitHub-Login: alexander-zierhut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI from the Lint

- Attribute `mariadb_123` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
- Attribute `mariadb_123` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
