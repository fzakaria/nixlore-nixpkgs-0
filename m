From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] root: 6.36.04 -> 6.38.00
Date: Wed, 22 Oct 2025 21:17:02 +0000
Message-ID: <454678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454678
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft PR for now, but it's good to test already now if things work because we have updated the LLVM version that underlies ROOT from LLVM 18 to 20.

The hotfix introduced in https://github.com/NixOS/nixpkgs/pull/292446 to work around https://github.com/root-project/root/issues/14778 can also be removed, since the problem was fixed upstream with https://github.com/root-project/root/pull/19923

FYI @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454678
base-commit: e1a33b0febcaddba0425952cb99998cccdd8dcca
