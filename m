From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sat, 21 Nov 2026 13:21:06 +0000
Message-ID: <567960.c7063209172@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-7063209172
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 9.12+ built with the default flavour is known to segfault on several exotic architectures, including [loongarch64](https://gitlab.haskell.org/ghc/ghc/-/work_items/25594#note_672902), [riscv64](https://gitlab.haskell.org/ghc/ghc/-/work_items/25594), and [s390x](https://gitlab.haskell.org/ghc/ghc/-/work_items/25541). We've reproduced the issue on loongarch64, and https://github.com/NixOS/nixpkgs/pull/591044 should provide a temporary workaround that also fixes the GNOME closure for us. This is currently the only blocker for loongarch64.
