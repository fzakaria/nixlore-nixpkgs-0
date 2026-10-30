From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.05] gcc: improve `postInstallSaveChecksumPhase`
Date: Fri, 30 Oct 2026 21:30:29 +0000
Message-ID: <580989.r5718872148@nixpkgs.nixlore.dev>
In-Reply-To: <580989@nixpkgs.nixlore.dev>
References: <580989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580989#pullrequestreview-5718872148
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that `{gcc{13,14,15,16}Stdenv,stdenv}{,.tests}` and `tests.stdenv.tests-stdenv-gcc-stageCompare` build on `x86_64-linux` and `aarch64-linux`
- Verified that `{gcc{14,15}Stdenv,stdenv}{,.tests}` build on `aarch64-darwin` (13 and 16 are existing failures)
- Verified that `{pkgsStatic,pkgsMusl,pkgsi686Linux,pkgsCross.aarch64-multiplatform,pkgsCross.riscv64}.stdenv` build on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
