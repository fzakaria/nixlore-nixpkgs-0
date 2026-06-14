From: "James Gallicchio" <jamesgallicchio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add jamesgallicchio
Date: Sun, 14 Jun 2026 19:41:38 +0000
Message-ID: <531766.patch.0abeccc294d4@nixpkgs.nixlore.dev>
In-Reply-To: <531766@nixpkgs.nixlore.dev>
References: <531766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531766/commits/0abeccc294d4ad9f24c816cfc8d92c6a33fc2351
X-GitHub-Login: JamesGallicchio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 5 +++++
 pkgs/by-name/p2/p2pool/package.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6cb738e8b39e..1c9c6e76ab92 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12197,6 +12197,11 @@
     github = "james-atkins";
     githubId = 9221409;
   };
+  jamesgallicchio = {
+    name = "James Gallicchio";
+    github = "JamesGallicchio";
+    githubId = 13753903;
+  };
   jamespeapen = {
     name = "James Eapen";
     email = "james.eapen@vai.org";
diff --git a/pkgs/by-name/p2/p2pool/package.nix b/pkgs/by-name/p2/p2pool/package.nix
index 75c5a157647b..c2fc5709a559 100644
--- a/pkgs/by-name/p2/p2pool/package.nix
+++ b/pkgs/by-name/p2/p2pool/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
       ratsclub
       JacoMalan1
       jk
+      jamesgallicchio
     ];
     mainProgram = "p2pool";
     platforms = lib.platforms.all;
