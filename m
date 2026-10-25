From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightcraft: 0.13.0 -> 0.14.0
Date: Sun, 25 Oct 2026 19:22:27 +0000
Message-ID: <578947.patch.f577ea75a4ce@nixpkgs.nixlore.dev>
In-Reply-To: <578947@nixpkgs.nixlore.dev>
References: <578947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578947/commits/f577ea75a4ce04ba5c412178497b2b26e2e0b083
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightcraft/package.nix b/pkgs/by-name/li/lightcraft/package.nix
index 4b0784dde1c2..ef07b8a3d92d 100644
--- a/pkgs/by-name/li/lightcraft/package.nix
+++ b/pkgs/by-name/li/lightcraft/package.nix
@@ -38,7 +38,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lightcraft";
-  version = "0.13.0";
+  version = "0.14.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -52,10 +52,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "lightcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Na19eHTWkBZKjaRhU6V2RNnNExaxCuWrIIp4F9VwhUg=";
+    hash = "sha256-v6UZTeyxzDZ1bFoYGwvwv6tF11qQNXf4ib8siGjpcHU=";
   };
 
-  cargoHash = "sha256-9gOmTjzqwwMdXFxBOgihSDtc0ywmZNvBzrVTRIaF2lQ=";
+  cargoHash = "sha256-dM3yj2Jux7zlk9ycTxY3++D/rKIkEqsyAkM304Ute3k=";
 
   cargoBuildFlags = [
     "--package=lightcraft"
