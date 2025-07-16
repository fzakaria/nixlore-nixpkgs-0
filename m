From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: update oldestSupportedRelease
Date: Wed, 16 Jul 2025 22:18:44 +0000
Message-ID: <425942.patch.9795053bcdbb@nixpkgs.nixlore.dev>
In-Reply-To: <425942@nixpkgs.nixlore.dev>
References: <425942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425942/commits/9795053bcdbbb675d22005cfbfbb03c244c515d4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was forgotten during the release process and was cause for
confusion on Matrix.
---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 2364002668a9..2dc8516d8ed1 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -409,7 +409,7 @@ in
   */
   oldestSupportedRelease =
     # Update on master only. Do not backport.
-    2411;
+    2505;
 
   /**
     Whether a feature is supported in all supported releases (at the time of
