From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex-acp: co-build codex in passthru tests
Date: Sat, 26 Sep 2026 09:25:11 +0000
Message-ID: <516784.c5845005084@nixpkgs.nixlore.dev>
In-Reply-To: <516784@nixpkgs.nixlore.dev>
References: <516784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516784#issuecomment-5845005084
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as superseded.

#551944 (merged) replaced the archived `zed-industries` Rust packaging of this adapter with the `agentclientprotocol/codex-acp` npm packaging, and current `pkgs/by-name/co/codex-acp/package.nix` already takes `codex` as a build input and wraps the binary with `--set-default CODEX_PATH ${lib.getExe codex}`.

Because `codex` is now required to *build* `codex-acp`, the `passthru.tests.codex = codex` co-build proposed here no longer buys the co-validation it was meant to provide: building the package already builds `codex`.

Closing without merging; reopen only if a co-validation edge case reappears in the npm packaging.

Closing comment drafted with AI assistance (OpenCode / MiMo).
