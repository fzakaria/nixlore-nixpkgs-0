From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgrc: 0.6.34 -> 0.6.35
Date: Tue, 29 Sep 2026 10:49:44 +0000
Message-ID: <568214.r5351364152@nixpkgs.nixlore.dev>
In-Reply-To: <568214@nixpkgs.nixlore.dev>
References: <568214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568214#pullrequestreview-5351364152
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

**Tested** with the cached binary (`nix-store -r /nix/store/sxm3cykj45dfq501nb8rjsa4d5l7qyiz-rgrc-0.6.35` from the PR instructions):

- `rgrc --version` → `rgrc 0.6.35`, exit code 0
- `rgrc -c df df -h` and `df -h | rgrc -c df` colorize output as expected — ANSI escapes present with `--color=on`, fully suppressed with `--color=off`
- `rgrc --aliases` correctly lists the embedded configs
- Exit codes from the wrapped command are forwarded correctly

Works as expected. LGTM

Reviewed-by: sedlund <sedlund@users.noreply.github.com>
