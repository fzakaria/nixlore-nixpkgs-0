From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Sun, 29 Nov 2026 09:38:24 +0000
Message-ID: <587973.r6102306432@nixpkgs.nixlore.dev>
In-Reply-To: <587973@nixpkgs.nixlore.dev>
References: <587973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973#pullrequestreview-6102306432
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

praise: narrowing `--os` to the host OS is the right fix, and the new hashes hold

Built at the current head on x86_64-linux, aarch64-linux and aarch64-darwin:
https://github.com/NixOS/nixpkgs/pull/587973#issuecomment-7249928633
`--cpu="*"` keeps every CPU variant, so one hash per OS still covers both
architectures.

Assisted-by: pi 1.5.2 (opencode-go/deepseek-v4.1-flash), per the automation/AI policy.

Reviewed-by: DuskyElf <DuskyElf@users.noreply.github.com>
