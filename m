From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sampo: 0.22.0 -> 0.23.0
Date: Sun, 25 Oct 2026 12:30:06 +0000
Message-ID: <578781.patch.26fe077ceb95@nixpkgs.nixlore.dev>
In-Reply-To: <578781@nixpkgs.nixlore.dev>
References: <578781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578781/commits/26fe077ceb95cdfe5e7b6b4a0d5cbbec7419255b
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sampo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sampo/package.nix b/pkgs/by-name/sa/sampo/package.nix
index 7765166a97d7..fa71ba730984 100644
--- a/pkgs/by-name/sa/sampo/package.nix
+++ b/pkgs/by-name/sa/sampo/package.nix
@@ -9,17 +9,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sampo";
-  version = "0.22.0";
+  version = "0.23.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bruits";
     repo = "sampo";
     tag = "cargo-sampo-v${finalAttrs.version}";
-    hash = "sha256-1JIrUUf1XraM6JblZk2OAjKsELboOMZF8Qv3PpMpsl4=";
+    hash = "sha256-LcmLEauBHwCAXGV7x8zfWe9FKNjjcsTXiMnIL9xqVHk=";
   };
 
-  cargoHash = "sha256-HEp93V3nz+uFaqRuj8E6GUqIQhtrQ56snS5hSoFwZQU=";
+  cargoHash = "sha256-VWCv4XCUlWwtRW2xpl+1fugFQ3AunkwJE2jBqmm9y7c=";
 
   nativeBuildInputs = [ pkg-config ];
 
