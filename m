From: "Saad Nadeem" <saad29nadeem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] impala: add BridgeSenseDev as maintainer
Date: Mon, 29 Dec 2025 04:09:15 +0000
Message-ID: <474957.patch.a1e45cf5c0ea@nixpkgs.nixlore.dev>
In-Reply-To: <474957@nixpkgs.nixlore.dev>
References: <474957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474957/commits/a1e45cf5c0eaf654df34a93301c52f1f21a83b08
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/impala/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/impala/package.nix b/pkgs/by-name/im/impala/package.nix
index d64655d707d2..9a207f17ccbb 100644
--- a/pkgs/by-name/im/impala/package.nix
+++ b/pkgs/by-name/im/impala/package.nix
@@ -21,6 +21,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/pythops/impala";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.nydragon ];
+    maintainers = with lib.maintainers; [
+      nydragon
+      bridgesense
+    ];
   };
 }
