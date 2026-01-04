From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix write_version_suffix with --file
Date: Sun, 04 Jan 2026 12:49:46 +0000
Message-ID: <474438.r3624990227@nixpkgs.nixlore.dev>
In-Reply-To: <474438@nixpkgs.nixlore.dev>
References: <474438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474438#pullrequestreview-3624990227
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
- The linter checks are still failing. Please run `nix-build -A nixos-rebuild-ng.tests.linters` locally to find which issues to fix
- As any other `nixos-rebuild-ng` PR, this needs to target `staging-nixos` branch
