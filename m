From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/trivial: Bump oldestSupportedRelease to 2605
Date: Wed, 01 Jul 2026 12:02:48 +0000
Message-ID: <537394.patch.53cd6f263c9a@nixpkgs.nixlore.dev>
In-Reply-To: <537394@nixpkgs.nixlore.dev>
References: <537394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537394/commits/53cd6f263c9a90ae02fdcabceb7db10c60e3d3cd
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 25.11 is end-of-life.
---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 9f0f5daf1332..9288a9e1b1db 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -474,7 +474,7 @@ in
   */
   oldestSupportedRelease =
     # Update on master only. Do not backport.
-    2511;
+    2605;
 
   /**
     Whether a feature is supported in all supported releases (at the time of
