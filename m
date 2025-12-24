From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 3.0.10 -> 3.0.11
Date: Wed, 24 Dec 2025 00:26:55 +0000
Message-ID: <468010.r3609603962@nixpkgs.nixlore.dev>
In-Reply-To: <468010@nixpkgs.nixlore.dev>
References: <468010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468010#pullrequestreview-3609603962
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a bugfix+feature release (no incompatibilities are listed): 
- https://codeberg.org/guile/guile/src/tag/v3.0.11/NEWS
- https://www.gnu.org/software/guile/news/gnu-guile-3011-released.html

Includes support for SRFI-197: Pipeline Operators (The threading macro `-> ->>` in Clojure) and JIT compilation for RISCV targets.

Reviewed-by: ghost <ghost@users.noreply.github.com>
