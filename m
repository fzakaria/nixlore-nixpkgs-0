From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flannel: 0.28.10 -> 0.28.11
Date: Sat, 21 Nov 2026 23:43:53 +0000
Message-ID: <590936.r6008913984@nixpkgs.nixlore.dev>
In-Reply-To: <590936@nixpkgs.nixlore.dev>
References: <590936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590936#pullrequestreview-6008913984
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] source hash matches the v0.28.11 tag
- [x] `go build ./...` passes
- [ ] style guide: the package is old-style (not from this PR)

Suggestions for later, not for this PR: use `finalAttrs` instead of `rec`, `tag` instead of `rev`, and `hash` instead of `sha256`.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
