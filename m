From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autossh-ng: init: autossh without autossh
Date: Tue, 10 Mar 2026 14:27:38 +0000
Message-ID: <490769.c4031822771@nixpkgs.nixlore.dev>
In-Reply-To: <490769@nixpkgs.nixlore.dev>
References: <490769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490769#issuecomment-4031822771
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. See the above question about a possible stray comment in the test.

I think I'm overlooking it, which do you mean?

>     2. Maybe we should add a line to `doc/release-notes/rl-2605.section.md` under "Other Notable Changes" advertising the new module.

Good idea, will do.

>     3. This is based on `staging-nixos`.  Why not `master`?

I somehow got the impression that changes to the nixos tests should go through that, but on second look that indeed does not seem accurate.
