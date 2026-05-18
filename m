From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.1.141 -> 2.1.143
Date: Mon, 18 May 2026 06:52:17 +0000
Message-ID: <521277.c4475141910@nixpkgs.nixlore.dev>
In-Reply-To: <521277@nixpkgs.nixlore.dev>
References: <521277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521277#issuecomment-4475141910
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #521463, which bumps to the same version (2.1.143) and additionally updates `vscode-extensions.anthropic.claude-code` (with all four target-platform vsix hashes refreshed) — this PR only touches `pkgs/by-name/cl/claude-code/manifest.json` and leaves the VSCode extension stale at 2.1.141. #521463 passed `nixpkgs-review` green on x86_64-linux, aarch64-linux, x86_64-darwin, and aarch64-darwin. Closing as superseded; thanks r-ryantm.
