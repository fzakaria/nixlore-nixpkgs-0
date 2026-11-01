From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.libparse-python: rename to lln-libparse
Date: Sun, 01 Nov 2026 09:22:31 +0000
Message-ID: <581689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581689
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's actual distribution name is "lln-libparse", not "libparse-python". Match it instead of working around the mismatch with dontCheckPythonMetadata.

Addresses review feedback on #551828:
https://github.com/NixOS/nixpkgs/pull/551828#pullrequestreview-5725566477

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581689
base-commit: 20df2085156258b507c216ac8a1f0202887121f2
