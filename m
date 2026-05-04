From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 04 May 2026 10:20:59 +0000
Message-ID: <452306.c4370255372@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-4370255372
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reorganized into 4 atomic commits:
- `clang, cc-wrapper: make wrapper flang-aware`
- `flang-rt: add runtime package` (wired with `buildFlang` from the start)
- `flang: package standalone flang with LLVM 20+ driver fixes` — patches now apply to LLVM 20+; the two LLVM 22 already merged upstream are skipped there
- `llvm/mlir: fix MLIRConfig.cmake to support external tablegen overrides` — also rolls in the dummy-target removal it obsoletes

@alyssais  Take another look when you have time.
