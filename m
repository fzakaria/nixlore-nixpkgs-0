From: "backspace-phill" <mail@backspace-phill.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add backspace-phill
Date: Mon, 16 Nov 2026 17:43:56 +0000
Message-ID: <589106.patch.ab570c849e89@nixpkgs.nixlore.dev>
In-Reply-To: <589106@nixpkgs.nixlore.dev>
References: <589106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589106/commits/ab570c849e8997e592e11da6c5962924ad46be9d
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 6 ++++++
 pkgs/by-name/gr/gram/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 49aa07ac9d26..e826b2e75bce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3241,6 +3241,12 @@
     githubId = 333807;
     name = "Pascal Bach";
   };
+  backspace-phill = {
+    name = "backspace-phill";
+    email = "mail@backspace-phill.de";
+    github = "backspace-phill";
+    githubId = 87976190;
+  };
   backtail = {
     name = "Max Genson";
     email = "mail@maxgenson.de";
diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
index 89f07e1cafdb..196dc47ab233 100644
--- a/pkgs/by-name/gr/gram/package.nix
+++ b/pkgs/by-name/gr/gram/package.nix
@@ -196,6 +196,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       niklaskorz
+      backspace-phill
     ];
     mainProgram = "gram";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
