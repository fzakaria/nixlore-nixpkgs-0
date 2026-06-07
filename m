From: "thrix" <thrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolhive: 0.26.1 -> 0.29.1
Date: Sun, 07 Jun 2026 23:17:51 +0000
Message-ID: <518478.r4445996451@nixpkgs.nixlore.dev>
In-Reply-To: <518478@nixpkgs.nixlore.dev>
References: <518478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518478#pullrequestreview-4445996451
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

✅ Test passed — toolhive 0.29.1 builds and runs cleanly.

What I did

Built the PR's current head commit (0c499291…, not the stale 129b2878… in the bot body) via:
nix build "github:r-ryantm/nixpkgs/0c499291fcf1e3d2fbbfc8797efe6a6aef33eedf#toolhive"

Results

```
┌───────────────────────┬───────────────────────────────────────────────────────────────────┐
│         Check         │                              Result                               │
├───────────────────────┼───────────────────────────────────────────────────────────────────┤
│ Build                 │ ✅ exit 0 → …-toolhive-0.29.1                                     │
├───────────────────────┼───────────────────────────────────────────────────────────────────┤
│ Version landed        │ ✅ 0.29.1 (matches title; the 0.27.0 in the bot's body was stale) │
├───────────────────────┼───────────────────────────────────────────────────────────────────┤
│ checkPhase (Go tests) │ ✅ passed (cmd packages have no test files)                       │
├───────────────────────┼───────────────────────────────────────────────────────────────────┤
│ Binaries produced     │ ✅ thv (127 M) + thv-operator (79 M)                              │
├───────────────────────┼───────────────────────────────────────────────────────────────────┤
│ thv version           │ ✅ runs (Go 1.26.3, linux/amd64)                                  │
├───────────────────────┼───────────────────────────────────────────────────────────────────┤
│ thv --help            │ ✅ full command tree renders                                      │
├───────────────────────┼───────────────────────────────────────────────────────────────────┤
│ thv-operator --help   │ ✅ flags render                                                   │
└───────────────────────┴───────────────────────────────────────────────────────────────────┘
```

Reviewed-by: thrix <thrix@users.noreply.github.com>
