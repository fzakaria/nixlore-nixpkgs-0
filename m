From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/image/amend-repart-definitions: appease new ruff lints
Date: Mon, 03 Aug 2026 10:11:27 +0000
Message-ID: <548748.patch.7fbc7581243b@nixpkgs.nixlore.dev>
In-Reply-To: <548748@nixpkgs.nixlore.dev>
References: <548748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548748/commits/7fbc7581243bf5552f6c82057a1fc521d90d087f
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
 
