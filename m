From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] domine: make proper meta section
Date: Sun, 23 Nov 2025 23:19:03 +0000
Message-ID: <464410.patch.4b5717f59c11@nixpkgs.nixlore.dev>
In-Reply-To: <464410@nixpkgs.nixlore.dev>
References: <464410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464410/commits/4b5717f59c11c1742e097398cd213237fc20383a
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/domine/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/domine/package.nix b/pkgs/by-name/do/domine/package.nix
index ea4d2c2e777e..2ab3339eb520 100644
--- a/pkgs/by-name/do/domine/package.nix
+++ b/pkgs/by-name/do/domine/package.nix
@@ -16,5 +16,12 @@ buildDartApplication {
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
-  meta.mainProgram = "domine";
+  meta = {
+    description = "Instantly search domains with expressions and AI";
+    homepage = "https://github.com/breitburg/domine";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+    mainProgram = "domine";
+  };
 }
