From: "Tristan Partin" <tristan@partin.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: add tristan957
Date: Tue, 04 Aug 2026 21:32:32 +0000
Message-ID: <549306.patch.ee63cb3ac324@nixpkgs.nixlore.dev>
In-Reply-To: <549306@nixpkgs.nixlore.dev>
References: <549306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549306/commits/ee63cb3ac324bb6803b9136f6787e12e650fb60b
X-GitHub-Login: tristan957
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 7 +++++++
 pkgs/by-name/mj/mjmap/package.nix | 5 ++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 181c14975699..3979d8a2d720 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29783,6 +29783,13 @@
     githubId = 5356506;
     name = "Tricia Tan";
   };
+  tristan957 = {
+    name = "Tristan Partin";
+    email = "tristan@partin.io";
+    github = "tristan957";
+    githubId = 11936772;
+    matrix = "@tristan957:matrix.org";
+  };
   trobert = {
     email = "thibaut.robert@gmail.com";
     github = "trobert";
diff --git a/pkgs/by-name/mj/mjmap/package.nix b/pkgs/by-name/mj/mjmap/package.nix
index d39299571e85..29da68ff6142 100644
--- a/pkgs/by-name/mj/mjmap/package.nix
+++ b/pkgs/by-name/mj/mjmap/package.nix
@@ -49,7 +49,10 @@ buildGoModule {
     homepage = "https://git.sr.ht/~rockorager/mjmap";
     license = lib.licenses.mpl20;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
-    maintainers = [ lib.maintainers.emily ];
+    maintainers = [
+      lib.maintainers.emily
+      lib.maintainers.tristan957
+    ];
     mainProgram = "mjmap";
     platforms = lib.platforms.unix;
   };
