From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf,autoPatchelfHook: sort library walks for determinism
Date: Wed, 26 Aug 2026 22:22:05 +0000
Message-ID: <556272.c5431803875@nixpkgs.nixlore.dev>
In-Reply-To: <556272@nixpkgs.nixlore.dev>
References: <556272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556272#issuecomment-5431803875
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduced to the sorting change only, following the discussion at https://discourse.nixos.org/t/can-we-explicitly-ban-llm-generated-pr-descriptions-commits/79736/31: plain `sorted()` in `glob()` and `sort -u` in the hook's find pipeline. The ordering heuristic and the `--search-path` rework are gone; commit message and description rewritten as a summary.
