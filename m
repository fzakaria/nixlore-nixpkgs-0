From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goose: Arbitrary command execution in goose CLI via `goose review` via git core.fsmonitor
Date: Mon, 19 Oct 2026 08:16:32 +0000
Message-ID: <551409.c6262798062@nixpkgs.nixlore.dev>
In-Reply-To: <551409@nixpkgs.nixlore.dev>
References: <551409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551409#issuecomment-6262798062
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't affect nixpkgs, I think. The vulnerable command, `goose review`, was added in aaif-goose/goose#9114 (May 2026), after 1.28.0: release-26.05's goose-cli 1.28.0 has no `review` subcommand, and master is already at 1.55.0, which has the fix (1.44.0). So this can probably be closed.
