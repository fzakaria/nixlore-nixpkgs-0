From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-plz: 0.4.3 -> 0.5.0
Date: Fri, 04 Dec 2026 13:13:02 +0000
Message-ID: <597497.patch.6331bd61c8a0@nixpkgs.nixlore.dev>
In-Reply-To: <597497@nixpkgs.nixlore.dev>
References: <597497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597497/commits/6331bd61c8a02ca163c7891c5fdd8158a5e71cda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/release-plz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/release-plz/package.nix b/pkgs/by-name/re/release-plz/package.nix
index f3b968b19abf..2d0ddc8ceb8e 100644
--- a/pkgs/by-name/re/release-plz/package.nix
+++ b/pkgs/by-name/re/release-plz/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "release-plz";
-  version = "0.4.3";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "release-plz";
     repo = "release-plz";
     rev = "release-plz-v${finalAttrs.version}";
-    hash = "sha256-lUyhbf4KD9QVUBebgcrfTWkHV4PBxvNZMQlObCU8jwM=";
+    hash = "sha256-cTFbPcSpWb9dij3wrN1+dO83vJiOpCpkxBC8n3s+7Wo=";
   };
 
-  cargoHash = "sha256-wYDAx23ayZCHFTTB3bLHt7ar6FOh+9kIR0WexbvGeyc=";
+  cargoHash = "sha256-FryCnR3CJyMfAxNQy1gKRXdfZ1SsgC3ttYtW2cmN9Ts=";
 
   nativeBuildInputs = [
     installShellFiles
