From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/trivial: bump oldestSupportedRelease to 2511
Date: Fri, 02 Jan 2026 22:07:30 +0000
Message-ID: <476384.patch.58bcaa08e67c@nixpkgs.nixlore.dev>
In-Reply-To: <476384@nixpkgs.nixlore.dev>
References: <476384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476384/commits/58bcaa08e67c5520470585a5a47c040357cfa200
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25.05 is EOL now.
---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index be67e0f3d539..45a8ec9169f5 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -432,7 +432,7 @@ in
   */
   oldestSupportedRelease =
     # Update on master only. Do not backport.
-    2505;
+    2511;
 
   /**
     Whether a feature is supported in all supported releases (at the time of
