From: "kanywst" <kanywst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] y509: init at 1.15.0
Date: Wed, 09 Sep 2026 13:21:43 +0000
Message-ID: <559182.c5602555193@nixpkgs.nixlore.dev>
In-Reply-To: <559182@nixpkgs.nixlore.dev>
References: <559182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559182#issuecomment-5602555193
X-GitHub-Login: kanywst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on current master and bumped to 1.2.0, which adds STARTTLS for nntp and lmtp, the negotiated TLS version and cipher suite in `--json`, and generated completions for all four shells.

`go.mod` and `go.sum` are unchanged since 1.0.4, so `vendorHash` is untouched. `nix-build -A y509` passes on aarch64-darwin and `versionCheckPhase` reports 1.2.0.

Still two commits.
