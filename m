From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kache: add update script
Date: Fri, 09 Oct 2026 18:55:54 +0000
Message-ID: <572101.c6087290017@nixpkgs.nixlore.dev>
In-Reply-To: <572101@nixpkgs.nixlore.dev>
References: <572101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572101#issuecomment-6087290017
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't strictly necessary, indeed `r-ryantm` will still find new versions through github releases without an update script. This makes manual bumps with the nix update script work though (ie. `nix-shell maintainers/scripts/update.nix --argstr package kache`). I think it's a good practice to have an explicit `updateScript` (see https://github.com/NixOS/nixpkgs/tree/master/pkgs#automatic-package-updates).
