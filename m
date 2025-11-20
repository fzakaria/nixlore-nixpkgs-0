From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: 0-unstable-2025-11-13 -> 0-unstable-2025-11-19
Date: Thu, 20 Nov 2025 20:46:30 +0000
Message-ID: <463551.patch.8ed0edb6611a@nixpkgs.nixlore.dev>
In-Reply-To: <463551@nixpkgs.nixlore.dev>
References: <463551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463551/commits/8ed0edb6611a78f801c887e813913269eca1cf9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index c45254893556..3d77c96eb5f9 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -21,12 +21,12 @@
 
 rustPlatform.buildRustPackage {
   pname = "crosvm";
-  version = "0-unstable-2025-11-13";
+  version = "0-unstable-2025-11-19";
 
   src = fetchgit {
     url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "3d7db6c9fded7a184e279ca9170abfa94fd59e34";
-    hash = "sha256-sRl0ABggh1u3ctsqA/OSgDKtB1mO6zNHiRKvZ316sOM=";
+    rev = "470e07c23ea9f76fcbc922b03465be2d0d28e2ce";
+    hash = "sha256-/1B2ddxrefjoVUCir051vblftZAluCc80yY+StpFHXI=";
     fetchSubmodules = true;
   };
 
