From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport release-26.05] librewolf-unwrapped: 161.0.1-1 -> 162.0-1"
Date: Wed, 09 Dec 2026 21:04:03 +0000
Message-ID: <600020.patch.ac11534849d8@nixpkgs.nixlore.dev>
In-Reply-To: <600020@nixpkgs.nixlore.dev>
References: <600020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600020/commits/ac11534849d84c1c949a462d28d9d8bffbcd990b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-unwrapped/src.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
index 4ca7cb3277d9..c55448f8e42b 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.json
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "162.0-1",
+  "packageVersion": "161.0.1-1",
   "source": {
-    "rev": "162.0-1",
-    "hash": "sha256-RTrTeaeE683xZkXObJauyaNCR7PTlAd0U8MpDNHeuJk="
+    "rev": "161.0.1-1",
+    "hash": "sha256-L1SPhxPl6urT8Ib7+u8PicLcKViObMHA7cWW73l1kVc="
   },
   "firefox": {
-    "version": "162.0",
-    "hash": "sha512-5LyJhZoHUx/t/YTOYnZW/Df9OtkZ1DRP1ncK/PsDA+lTOmrphvS4uLxpVKDOejJqhji+5vsvjgJlWayWfOpOHQ=="
+    "version": "161.0.1",
+    "hash": "sha512-wL7xwnhNK3Nd1pkUZBDbCiNqDOjXrj2me77SO1E0VP0IxDVM6cZ5EBQWRhs/w4f8XaPy1/m3pIWZUCXDkeUI5w=="
   }
 }
