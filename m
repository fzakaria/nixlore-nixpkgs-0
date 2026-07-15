From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawarich: 1.9.2 -> 1.10.1
Date: Wed, 15 Jul 2026 18:17:48 +0000
Message-ID: <542171.r4706995460@nixpkgs.nixlore.dev>
In-Reply-To: <542171@nixpkgs.nixlore.dev>
References: <542171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542171#pullrequestreview-4706995460
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The default self-hosted stack now idles about 20% lighter (app container 452 → 325 MB, whole stack 843 → 690 MB): docker-compose.yml defaults to one Puma worker (WEB_CONCURRENCY=1) and 3 background job threads (BACKGROUND_PROCESSING_CONCURRENCY=3) — raise either env var for busier instances — and jemalloc now returns freed memory to the OS promptly.

Should we change anything about this?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542171 --additional-package dawarich.tests`
Commit: `5cf6b01caec07464fb25faa9700aa1b6bb85dd2f`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dawarich
- dawarich.tests.dawarich
