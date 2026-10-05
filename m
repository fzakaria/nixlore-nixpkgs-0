From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nix: move nix.nixPath into nix.settings.nix-path"
Date: Mon, 05 Oct 2026 13:33:33 +0000
Message-ID: <570514.c5995532364@nixpkgs.nixlore.dev>
In-Reply-To: <570514@nixpkgs.nixlore.dev>
References: <570514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570514#issuecomment-5995532364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something was broken in Lix, but I do not yet understand the full problem. Lets use this PR to get this fixed and ideally and a test case for NIX_PATH/settings.nix-path to builtins.nixPath to not introduce any regressions again. I have drafted the PR for now to make sure we do not merge it by accident again before we resolved this.

cc @Tom-Hubrecht
