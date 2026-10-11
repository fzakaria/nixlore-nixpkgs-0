From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpiboot: 20250908-162618-bookworm -> 20261002-115811
Date: Sun, 11 Oct 2026 05:45:15 +0000
Message-ID: <572706.patch.1b360f1086d9@nixpkgs.nixlore.dev>
In-Reply-To: <572706@nixpkgs.nixlore.dev>
References: <572706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572706/commits/1b360f1086d9924de5b6737e112283e6f7ad85be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpiboot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
index ab25daf1743a..1df4b0f02aee 100644
--- a/pkgs/by-name/rp/rpiboot/package.nix
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpiboot";
-  version = "20250908-162618-bookworm";
+  version = "20261002-115811";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "usbboot";
     tag = finalAttrs.version;
-    hash = "sha256-BJOm8VBEbrUasYwuV8NqwmsolJzmaqIaxYqj9EkU5hc=";
+    hash = "sha256-+AaJAbBqDpYT4YQdSxyNo4zqWM3/spF8uDVV1HiI1Lw=";
     fetchSubmodules = true;
   };
 
