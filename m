From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wildergarden-maim: init at 0-unstable-2025-12-17
Date: Wed, 17 Jun 2026 17:00:06 +0000
Message-ID: <461467.c4733124743@nixpkgs.nixlore.dev>
In-Reply-To: <461467@nixpkgs.nixlore.dev>
References: <461467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461467#issuecomment-4733124743
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there are new requirements for package additions:

- Attribute `pkgs.wildergarden-maim` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/by-name/wi/wildergarden-maim/package.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
- Attribute `pkgs.wildergarden-maim` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/wi/wildergarden-maim/package.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.

Please fix them, then I can merge. Also the version should be `1.1.1-unstable-2025-12-17` (the last stable release comes first).
