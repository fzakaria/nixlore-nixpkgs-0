From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] pkgs/desktops/mate: prep for dissolving mate scope
Date: Wed, 24 Dec 2025 15:18:36 +0000
Message-ID: <473445.c3690083815@nixpkgs.nixlore.dev>
In-Reply-To: <473445@nixpkgs.nixlore.dev>
References: <473445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473445#issuecomment-3690083815
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested a `nix-shell maintainers/scripts/update.nix --arg predicate '(path: pkg: let lib = import <nixpkgs/lib>; in lib.lists.elem lib.teams.mate (pkg.meta.teams or []))' --argstr keep-going true --argstr commit true --argstr max-workers 3` run.
