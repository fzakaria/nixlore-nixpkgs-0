From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htmx-lsp: 0.1.0-unstable-2025-06-14 -> 0.2.0-unstable-2025-10-18
Date: Sun, 01 Nov 2026 21:52:39 +0000
Message-ID: <581722.r5730447824@nixpkgs.nixlore.dev>
In-Reply-To: <581722@nixpkgs.nixlore.dev>
References: <581722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581722#pullrequestreview-5730447824
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. hash matches a05bf01 (Cargo.toml says 0.2.0, so the version string is right), builds on x86_64-linux. no --version so versionCheckHook can't be used; I ran an LSP initialize over stdio instead and got capabilities back (completion, hover). thanks for explaining why main over the tag.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
