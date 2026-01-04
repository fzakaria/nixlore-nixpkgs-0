From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: don't pass local flake evaluation flags to remote builders
Date: Sun, 04 Jan 2026 12:51:26 +0000
Message-ID: <474413.c3708060835@nixpkgs.nixlore.dev>
In-Reply-To: <474413@nixpkgs.nixlore.dev>
References: <474413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474413#issuecomment-3708060835
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code-wise LGTM, however:

- The linter checks are still failing. Please run `nix-build -A nixos-rebuild-ng.tests.linters` locally to find which issues to fix
- As any other `nixos-rebuild-ng` PR, this needs to target `staging-nixos` branch
