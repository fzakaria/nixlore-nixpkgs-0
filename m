From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/53] nxv: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:49 +0000
Message-ID: <514908.patch.ba2fd17b3ece@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/ba2fd17b3ece92f1ef3d4800c37272ca71180815
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nx/nxv/package.nix b/pkgs/by-name/nx/nxv/package.nix
index a3988b8835f1..13b420dc4059 100644
--- a/pkgs/by-name/nx/nxv/package.nix
+++ b/pkgs/by-name/nx/nxv/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.1.4";
 
   src = fetchFromGitHub {
-    owner = "jamesbrink";
+    owner = "utensils";
     repo = "nxv";
     tag = "v${finalAttrs.version}";
     hash = "sha256-714babrR7inR+zkFSk8eqho4GIvUn6ITj7S54i5UcBI=";
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       commit to use with `nix shell nixpkgs/<commit>#package`.
     '';
     homepage = "https://nxv.urandom.io";
-    changelog = "https://github.com/jamesbrink/nxv/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/utensils/nxv/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yiyu ];
     mainProgram = "nxv";
