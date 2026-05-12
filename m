From: "sotormd" <sotormd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kloak: 0.7.8-1 -> 0.8.0-1
Date: Tue, 12 May 2026 09:33:14 +0000
Message-ID: <519315.patch.a804b0a3340d@nixpkgs.nixlore.dev>
In-Reply-To: <519315@nixpkgs.nixlore.dev>
References: <519315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519315/commits/a804b0a3340de10d961dd58032ca2fbc5fb18a83
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/kloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
index 59b2c18c2e5f..06e26d0c3fcb 100644
--- a/pkgs/by-name/kl/kloak/package.nix
+++ b/pkgs/by-name/kl/kloak/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kloak";
-  version = "0.7.8-1";
+  version = "0.8.0-1";
 
   src = fetchFromGitHub {
     owner = "Whonix";
     repo = "kloak";
     tag = finalAttrs.version;
-    hash = "sha256-V9t7fQ3K5OIWKhvFiX5Hsf0WzAQUWiZojgbjc38Z1Nk=";
+    hash = "sha256-lOJLOkswGW5xvFxb9gKQBV3+UMh9/m1nGvH5oKLBkwE=";
   };
 
   strictDeps = true;
