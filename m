From: "FraI3mega" <projeapp2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add frai3mega
Date: Thu, 19 Nov 2026 19:10:24 +0000
Message-ID: <590560.patch.fcd1e55a755b@nixpkgs.nixlore.dev>
In-Reply-To: <590560@nixpkgs.nixlore.dev>
References: <590560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590560/commits/fcd1e55a755b2bbba62455cff6e47022de4cfb3a
X-GitHub-Login: FraI3mega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/lo/lookout/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5f10668d0176..baf0049047f1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9916,6 +9916,12 @@
     githubId = 189939;
     name = "Santhosh Raju";
   };
+  frai3mega = {
+    email = "frai3mega@213742.xyz";
+    github = "FraI3mega";
+    githubId = 69040313;
+    name = "Franciszek Sośniak";
+  };
   fraioveio = {
     email = "francesco@vecchia.lol";
     github = "FraioVeio";
diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
index a108f5fc51a0..37802f9d6394 100644
--- a/pkgs/by-name/lo/lookout/package.nix
+++ b/pkgs/by-name/lo/lookout/package.nix
@@ -120,6 +120,7 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       cloudglides
+      frai3mega
     ];
     platforms = lib.platforms.linux;
     mainProgram = "lookout";
