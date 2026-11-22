From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcat-unwrapped: 0.6.8 -> 0.6.9
Date: Sun, 22 Nov 2026 23:36:03 +0000
Message-ID: <591905.patch.d7d9126f4f13@nixpkgs.nixlore.dev>
In-Reply-To: <591905@nixpkgs.nixlore.dev>
References: <591905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591905/commits/d7d9126f4f133a7440c62c1184f83c1838ca42e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcat-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcat-unwrapped/package.nix b/pkgs/by-name/mc/mcat-unwrapped/package.nix
index 43d5338c0ef2..b1dff9cd2d45 100644
--- a/pkgs/by-name/mc/mcat-unwrapped/package.nix
+++ b/pkgs/by-name/mc/mcat-unwrapped/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mcat-unwrapped";
-  version = "0.6.8";
+  version = "0.6.9";
 
   src = fetchFromGitHub {
     owner = "Skardyy";
     repo = "mcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l7b5b/ChXsj1pgEMNjGeqlmSF1NVo14uSDyogf+vO+A=";
+    hash = "sha256-AwMzEKZ/e5Sbzmv7DBmBmGGy6xOm0lu8aLzTHNh60t8=";
   };
 
-  cargoHash = "sha256-2iGUe3Wm8wa/8uj1U3U0U4p6jGKUJ4V0M9JMFMvU1j4=";
+  cargoHash = "sha256-j8aNKU8iY4fmi+IUvzk1hPkxSFhCL9Iz4alRZo74rKk=";
 
   nativeBuildInputs = [
     installShellFiles
