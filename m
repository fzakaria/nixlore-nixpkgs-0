From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] magic-vlsi: 8.3.628 -> 8.3.629
Date: Sat, 28 Mar 2026 10:30:31 +0000
Message-ID: <504337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504337
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove upstreamed patches:
  - fix-buffer-overflow-runstats.patch
  - fix_txinput_termbits.patch

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Ran "librelane --smoke-test" successfully (librelane depends on magic-vlsi and was the reason for the two patches dropped)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504337
base-commit: fcf3b4f4187de5284f187f9d276513aff9346cad
