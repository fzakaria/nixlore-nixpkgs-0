From: "Ali Alali alhammor" <alinader5525@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add danny19862025
Date: Tue, 20 Oct 2026 12:56:28 +0000
Message-ID: <576391.patch.11c5b83812ab@nixpkgs.nixlore.dev>
In-Reply-To: <576391@nixpkgs.nixlore.dev>
References: <576391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576391/commits/11c5b83812ab8a59b2d6b5056334f771a12548cb
X-GitHub-Login: mmknisali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 5 +++++
 pkgs/by-name/sp/spotlight/package.nix | 8 ++++----
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9aee3b2ee1e4..77c5d419719d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6530,6 +6530,11 @@
     name = "Dan Nixon";
     matrix = "@dannixon:matrix.org";
   };
+  danny19862025 = {
+    name = "danny19862025";
+    github = "danny19862025";
+    githubId = 225082087;
+  };
   dansbandit = {
     github = "dansbandit";
     githubId = 4530687;
diff --git a/pkgs/by-name/sp/spotlight/package.nix b/pkgs/by-name/sp/spotlight/package.nix
index 823ebf44f665..cd38b009b4c4 100644
--- a/pkgs/by-name/sp/spotlight/package.nix
+++ b/pkgs/by-name/sp/spotlight/package.nix
@@ -45,11 +45,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "danny19862025";
     repo = "spotlight";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-hhBwixcjVp4ZP406M/yNh/rybk/fJY2kCF2oONnzvcc=";
+    rev = "8f47baa446b8abfb53e766b7f07bc7b49e7b874c";
+    hash = "sha256-YehaJL9Rb58uEmGaTR8RUo+yrIEdLDVqARJoVVSm328=";
   };
 
-  cargoHash = "sha256-3FB+Wh0VLt3A/9oERH9WHDiv5/TJD/pJsf9uEc6kaXw=";
+  cargoHash = "sha256-BuWTx7ohs8cDYRFMY8yklAPjbE5j20ULbrtTaIz2vxg=";
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -137,7 +137,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Keyboard-first native Linux productivity launcher";
     homepage = "https://github.com/danny19862025/spotlight";
-    changelog = "https://github.com/danny19862025/spotlight/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/danny19862025/spotlight/commits/8f47baa446b8abfb53e766b7f07bc7b49e7b874c";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     mainProgram = "spotlight";
