From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autossh-ng: init: autossh without autossh
Date: Tue, 10 Mar 2026 14:15:05 +0000
Message-ID: <490769.c4031708222@nixpkgs.nixlore.dev>
In-Reply-To: <490769@nixpkgs.nixlore.dev>
References: <490769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490769#issuecomment-4031708222
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg doesn't seem to be responding today, so I ran the changed test with `nix-build ./default.nix -A nixosTests.nixos-rebuild-target-host-interrupted` and it passed.

Review comments:

1. See the above question about a possible stray comment in the test.
2. Maybe we should add a line to `doc/release-notes/rl-2605.section.md` under "Other Notable Changes" advertising the new module.
3. This is based on `staging-nixos`.  Why not `master`?
