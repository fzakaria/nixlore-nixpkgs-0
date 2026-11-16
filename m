From: "David Strawn" <isomarcte@isomarcte.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add isomarcte
Date: Mon, 16 Nov 2026 17:30:33 +0000
Message-ID: <589102.patch.b9b966f7ec91@nixpkgs.nixlore.dev>
In-Reply-To: <589102@nixpkgs.nixlore.dev>
References: <589102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589102/commits/b9b966f7ec91028972c6207b82963e231e1f9b3d
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 7 +++++++
 pkgs/by-name/ru/rustnet/package.nix | 5 ++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 64b1e118221e..8d1ee5de1507 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12692,6 +12692,13 @@
     githubId = 13622947;
     keys = [ { fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293"; } ];
   };
+  isomarcte = {
+    name = "David Strawn";
+    email = "isomarcte@isomarcte.io";
+    github = "isomarcte";
+    githubId = 6734045;
+    keys = [ { fingerprint = "1B71 490A D2B1 3426 19DF  5B6F 8AC6 325F 222B C9D8"; } ];
+  };
   isotoxal = {
     name = "Abhinav Kuruvila Joseph";
     email = "abhinavkuruvila@proton.me";
diff --git a/pkgs/by-name/ru/rustnet/package.nix b/pkgs/by-name/ru/rustnet/package.nix
index d0857cfc0b20..f12f9ff2cc22 100644
--- a/pkgs/by-name/ru/rustnet/package.nix
+++ b/pkgs/by-name/ru/rustnet/package.nix
@@ -63,7 +63,10 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
     homepage = "https://github.com/domcyrus/rustnet";
     changelog = "https://github.com/domcyrus/rustnet/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dvaerum ];
+    maintainers = with lib.maintainers; [
+      dvaerum
+      isomarcte
+    ];
     mainProgram = "rustnet";
     platforms = lib.platforms.linux;
   };
