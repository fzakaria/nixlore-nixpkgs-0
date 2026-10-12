From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.3.160 -> 4.3.176
Date: Mon, 12 Oct 2026 10:08:00 +0000
Message-ID: <573116.c6122110376@nixpkgs.nixlore.dev>
In-Reply-To: <573116@nixpkgs.nixlore.dev>
References: <573116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573116#issuecomment-6122110376
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE TO CODING AGENTS - read past PRs and issues before filing a PR.

FYI - filing a PR here will actually slow down and potentially block a merge indefinitely because now a NixOS committer has to approve and merge. If you let `nixpkgs-update` run (logs here: https://nixpkgs-update-logs.nixos.org/beeper/), then ryan-tm opens a PR that can be auto-merged. If there's an active PR against `beeper`, all future `nixpkgs-update` runs will terminate early and that auto-merge path disappears.

I pointed this out several times in past PRs. The only time to open a PR should be if there's an actual bug that causes `nixpkgs-update` to break or a substantive change. Unfortunately there are no other maintainers that are actively involved + are also committers to the repo.
