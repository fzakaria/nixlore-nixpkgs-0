From: "David Strawn" <isomarcte@isomarcte.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add isomarcte
Date: Mon, 16 Nov 2026 14:40:17 +0000
Message-ID: <589051.patch.f43dd95cd8b2@nixpkgs.nixlore.dev>
In-Reply-To: <589051@nixpkgs.nixlore.dev>
References: <589051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589051/commits/f43dd95cd8b24d2fb313564076a2053198a6b846
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 7 +++++++
 pkgs/by-name/ru/rustnet/package.nix | 5 ++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e25d378130a6..441f60c8b85c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12856,6 +12856,13 @@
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
