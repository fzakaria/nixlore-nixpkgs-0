From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python315: 3.15.0 -> 3.15.2
Date: Wed, 28 Oct 2026 18:09:55 +0000
Message-ID: <580173.patch.fee3f709eacd@nixpkgs.nixlore.dev>
In-Reply-To: <580173@nixpkgs.nixlore.dev>
References: <580173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580173/commits/fee3f709eacdd26c6ace52b47c4b49f87d01d12b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.15.2/whatsnew/changelog.html

fixes CVE 2026-114583 and CVE 2026-115557
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 06653b75dc3b..0583c54f97c5 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -79,10 +79,10 @@
       sourceVersion = {
         major = "3";
         minor = "15";
-        patch = "0";
+        patch = "2";
         suffix = "";
       };
-      hash = "sha256-ukvtG6NGuRaJC3bZ4yBFFCCqafZAiZfTPGZILurj1XU=";
+      hash = "sha256-i1U20oAULs9s3+FdEqIbocZeMAu/eyio0M24SVdXl94=";
       inherit passthruFun;
     };
 
