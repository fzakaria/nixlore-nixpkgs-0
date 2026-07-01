From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix pkgsStatic itemize test failure
Date: Wed, 01 Jul 2026 17:39:31 +0000
Message-ID: <537498.c4858503139@nixpkgs.nixlore.dev>
In-Reply-To: <537498@nixpkgs.nixlore.dev>
References: <537498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537498#issuecomment-4858503139
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## nixpkgs-review

Workflow run (x86_64-linux via lucasew/nixcfg): https://github.com/lucasew/nixcfg/actions/runs/28536382271

Status: **failure** (infra, not package)

No `nixpkgs-review` result was produced. The job failed because Magic Nix Cache / GHA cache was rate-limited (`HTTP 418` / `ResourceExhausted`), then substituter `http://127.0.0.1:37515` was disabled.

Locally on this change: `pkgsStatic.rsync` builds and passes `itemize` (44 tests).
