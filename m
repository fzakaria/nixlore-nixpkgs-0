From: "Bad3r" <25513724+Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.wfuzz: add bad3r as maintainer
Date: Mon, 04 May 2026 13:08:48 +0000
Message-ID: <516508.patch.71c6a80651ec@nixpkgs.nixlore.dev>
In-Reply-To: <516508@nixpkgs.nixlore.dev>
References: <516508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516508/commits/71c6a80651ec387e4306dc0bae6c4038ded6f816
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wfuzz/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index 1dd7d4cd39ae..0d8d5585791a 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -88,7 +88,10 @@ buildPythonPackage (finalAttrs: {
     '';
     homepage = "https://wfuzz.readthedocs.io";
     license = with lib.licenses; [ gpl2Only ];
-    maintainers = with lib.maintainers; [ pamplemousse ];
+    maintainers = with lib.maintainers; [
+      bad3r
+      pamplemousse
+    ];
     mainProgram = "wfuzz";
   };
 })
