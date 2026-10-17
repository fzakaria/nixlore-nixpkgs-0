From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaction: 2.5.1 -> 2.6.0
Date: Sat, 17 Oct 2026 08:49:38 +0000
Message-ID: <575185.patch.f7336929b811@nixpkgs.nixlore.dev>
In-Reply-To: <575185@nixpkgs.nixlore.dev>
References: <575185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575185/commits/f7336929b811c8a5df3af2a4eded235d8fc907b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reaction/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index 2ac26aeb3a47..cd07c205f522 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -13,17 +13,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "reaction";
-  version = "2.5.1";
+  version = "2.6.0";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "ppom";
     repo = "reaction";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a1ioQ+1CvC22tUeyVG8A7hciP+bXvX/UcRi0++To5Ik=";
+    hash = "sha256-8AAebeVbonWipmdwwdHp5W+uDBa9ueMZ50eYWfqGKV0=";
   };
 
-  cargoHash = "sha256-qbhNswQW6ExkMQ+KiAr50EOLiDScwm9hILiiN9GxGWU=";
+  cargoHash = "sha256-SOMYAdaMY3GGJotZRRY62rV9L0p86OJodC291oc76YQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
