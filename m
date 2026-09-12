From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud34: 34.0.3 -> 34.0.4
Date: Sat, 12 Sep 2026 14:50:14 +0000
Message-ID: <562616.patch.d8f9a34f4818@nixpkgs.nixlore.dev>
In-Reply-To: <562616@nixpkgs.nixlore.dev>
References: <562616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562616/commits/d8f9a34f4818f80573cfedf7e770743b0b738756
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 4f6cace5f931..11627029bb4b 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -69,8 +69,8 @@ in
   };
 
   nextcloud34 = generic {
-    version = "34.0.3";
-    hash = "sha512-NGPbverlJ1oHkbEVz4au1BxaE4/dGbsy7BKDemaYEGtvFy4k+xJkotTiCyuAW894QbIzjk4C8f1TlPvtgwzGlQ==";
+    version = "34.0.4";
+    hash = "sha256-APIm5jZPluCRirBhVxWPZmAbjO3CWvd39e5aMFb0K4M=";
     packages = nextcloud34Packages;
   };
 
