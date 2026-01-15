From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python315: 3.15.0a4 -> 3.15.0a5
Date: Thu, 15 Jan 2026 00:02:13 +0000
Message-ID: <480208.patch.20f324d70079@nixpkgs.nixlore.dev>
In-Reply-To: <480208@nixpkgs.nixlore.dev>
References: <480208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480208/commits/20f324d70079cb9bee53ddccb4d5a93cf8fad062
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/3.15/whatsnew/changelog.html#python-3-15-0-alpha-5
(cherry picked from commit 6a2319f8af98357a2223d4d83b23dcb64b199467)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 9c0e0e79cd85..4a927d2597ff 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -104,9 +104,9 @@
         major = "3";
         minor = "15";
         patch = "0";
-        suffix = "a4";
+        suffix = "a5";
       };
-      hash = "sha256-oKUh1cSAuJl52hrvzil1DrFYEowBeHKOv+91EcIbTnc=";
+      hash = "sha256-/uQNpkULZ1R8B53LKFLooD221X4GQVRmstMpREnbIu8=";
       inherit passthruFun;
     };
 
