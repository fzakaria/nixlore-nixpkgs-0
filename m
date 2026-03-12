From: "caverav" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] volatility3: add caverav as maintainer
Date: Thu, 12 Mar 2026 00:09:37 +0000
Message-ID: <499092.patch.4750529e11f1@nixpkgs.nixlore.dev>
In-Reply-To: <499092@nixpkgs.nixlore.dev>
References: <499092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499092/commits/4750529e11f1327fa7cf934340cb8c5d2c680f7c
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volatility3/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
index 54682212f06e..3633117be4a0 100644
--- a/pkgs/by-name/vo/volatility3/package.nix
+++ b/pkgs/by-name/vo/volatility3/package.nix
@@ -59,6 +59,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       free = false;
       url = "https://www.volatilityfoundation.org/license/vsl-v1.0";
     };
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      caverav
+      fab
+    ];
   };
 })
