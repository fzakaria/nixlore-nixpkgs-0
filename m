From: "ThePhoenix44" <ThePhoenix44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.effect: fix tests with newer testtools
Date: Sun, 08 Nov 2026 02:27:42 +0000
Message-ID: <584797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584797
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

\`assertEquals\` was removed in Python 3.12 and testtools no longer provides it; replace with \`assertEqual\` in \`postPatch\`. Also switch deprecated \`--replace\` to \`--replace-fail\`.

Fixes Hydra build 349533632. Tested: python313Packages.effect and python314Packages.effect, 120 passed.

ZHF: #584347

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584797
base-commit: 1d17ad50a7b35bbce5fdd8497a4560d27ba3002c
