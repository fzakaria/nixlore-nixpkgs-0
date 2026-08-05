From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314: 3.14.6 -> 3.14.7
Date: Wed, 05 Aug 2026 23:08:36 +0000
Message-ID: <549701.patch.78981bc555f6@nixpkgs.nixlore.dev>
In-Reply-To: <549701@nixpkgs.nixlore.dev>
References: <549701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549701/commits/78981bc555f664e9227dd6eaed06f5b6ee3b4694
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.14.7/whatsnew/changelog.html

(cherry picked from commit 0ef9e3a24027db909c89c6df6b14366dadd736e3)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 1d7b5fe795e0..b94cdecfe957 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -79,10 +79,10 @@
       sourceVersion = {
         major = "3";
         minor = "14";
-        patch = "6";
+        patch = "7";
         suffix = "";
       };
-      hash = "sha256-FDsd3e+uw70uIeO4ObNKK3+5hCJyiDxXZCDWBenzDGM=";
+      hash = "sha256-O0jayPtZ9i6qZ6yDwesSvaG3oIQG3ShuJSwRpmvif4E=";
       inherit passthruFun;
     };
 
