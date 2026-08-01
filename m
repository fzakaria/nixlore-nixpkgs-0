From: "Asa Paparo" <asapaparo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/image/repart: fix python formatting
Date: Sat, 01 Aug 2026 23:34:58 +0000
Message-ID: <548259.patch.111bee7ddf0b@nixpkgs.nixlore.dev>
In-Reply-To: <548259@nixpkgs.nixlore.dev>
References: <548259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548259/commits/111bee7ddf0bdbda3eb7aad819072891612305b0
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #545026 updated ruff to 0.16.0, which caused the
`config.system.build.image` output to fail due to a linting error in
`amend-repart-definitions.py`. This commit fixes the formatting so that
`nixosTests.appliance-repart-image` again passes.
---
 nixos/modules/image/amend-repart-definitions.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/image/amend-repart-definitions.py b/nixos/modules/image/amend-repart-definitions.py
index 939340266ab7..be8a207726fd 100644
--- a/nixos/modules/image/amend-repart-definitions.py
+++ b/nixos/modules/image/amend-repart-definitions.py
@@ -13,8 +13,8 @@ files using the same mechanism.
 """
 
 import json
-import sys
 import shutil
+import sys
 from pathlib import Path
 
 
