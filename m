From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] slh-dsa: add colinxu2020 as maintainer
Date: Thu, 12 Nov 2026 14:06:58 +0000
Message-ID: <587208.patch.9ba2ca783353@nixpkgs.nixlore.dev>
In-Reply-To: <587208@nixpkgs.nixlore.dev>
References: <587208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587208/commits/9ba2ca7833532a42fe8767a411196aef442ca9f5
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/slh-dsa/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/slh-dsa/default.nix b/pkgs/development/python-modules/slh-dsa/default.nix
index 01c303a2ad98..e888cd2cc54f 100644
--- a/pkgs/development/python-modules/slh-dsa/default.nix
+++ b/pkgs/development/python-modules/slh-dsa/default.nix
@@ -35,6 +35,9 @@ buildPythonPackage rec {
     description = "Pure Python implementation of the SLH-DSA algorithm";
     homepage = "https://github.com/colinxu2020/slhdsa";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ prusnak ];
+    maintainers = with lib.maintainers; [
+      colinxu2020
+      prusnak
+    ];
   };
 }
