From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix modules meta.maintainers issues
Date: Mon, 26 Jan 2026 22:36:58 +0000
Message-ID: <484155.c3802089162@nixpkgs.nixlore.dev>
In-Reply-To: <484155@nixpkgs.nixlore.dev>
References: <484155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484155#issuecomment-3802089162
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~With this most recent push, I *hope* the check fails in the expected manner(s).~~

We ***will*** be hitting previously uncaught issues.

EDIT: Well, no, because this is running as a workflow call so my changes aren't picked-up.

* * *

Since this became non-trivial, this will be split into at least three PRs:

 - The fixes the the modules
 - Fixing the GitHub action (overall)
 - Fixing `nix flake check`

Not sure where I'll be adding the new check, but I suppose it'll be in "fixing the GitHub action"...

Might even make sense to just remove the parallelism form the GitHub action and not be left responsible for whatever future issues crop-up
