From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightcraft: 0.21.1 -> 0.22.0
Date: Mon, 30 Nov 2026 00:05:01 +0000
Message-ID: <595305.patch.6ae5ba685d67@nixpkgs.nixlore.dev>
In-Reply-To: <595305@nixpkgs.nixlore.dev>
References: <595305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595305/commits/6ae5ba685d67baa5b5fad67f49ef70f7416bdd36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightcraft/package.nix b/pkgs/by-name/li/lightcraft/package.nix
index 5f25a7106d57..1061cdf5c70a 100644
--- a/pkgs/by-name/li/lightcraft/package.nix
+++ b/pkgs/by-name/li/lightcraft/package.nix
@@ -34,7 +34,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lightcraft";
-  version = "0.21.1";
+  version = "0.22.0";
 
   __structuredAttrs = true;
 
@@ -42,10 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "lightcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2iqJCmah1bEVCxQ1VeiPWuhuHcR6U6gj6BYYUu4EcsY=";
+    hash = "sha256-EKbSyyRlafkuAh2SUV91ig26sazj9ymUM5huyELT45c=";
   };
 
-  cargoHash = "sha256-TU5eFCjfZrpUTn9r/z5EOG5axvVMz5drG8be1GHjTMI=";
+  cargoHash = "sha256-0VAJdRwrIEl5gF0jEaNfz9A9wJwMXql2odjP/o5tYLw=";
 
   cargoBuildFlags = [
     "--package=lightcraft"
