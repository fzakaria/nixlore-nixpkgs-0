From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcat-unwrapped: 0.6.7 -> 0.6.8
Date: Tue, 10 Nov 2026 17:39:41 +0000
Message-ID: <586276.patch.63fc37517b8e@nixpkgs.nixlore.dev>
In-Reply-To: <586276@nixpkgs.nixlore.dev>
References: <586276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586276/commits/63fc37517b8e2c34bcbeb529700e4308108f8be9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcat-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcat-unwrapped/package.nix b/pkgs/by-name/mc/mcat-unwrapped/package.nix
index 0c2fb8614913..43d5338c0ef2 100644
--- a/pkgs/by-name/mc/mcat-unwrapped/package.nix
+++ b/pkgs/by-name/mc/mcat-unwrapped/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mcat-unwrapped";
-  version = "0.6.7";
+  version = "0.6.8";
 
   src = fetchFromGitHub {
     owner = "Skardyy";
     repo = "mcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6d9b8lRbaowaFscHoq+JQAe8Jfv7gs+h8rJYpt+vQes=";
+    hash = "sha256-l7b5b/ChXsj1pgEMNjGeqlmSF1NVo14uSDyogf+vO+A=";
   };
 
-  cargoHash = "sha256-MHa89zFlea4DnDjquifLpV27TfkTQXOOAQhiYi0esFg=";
+  cargoHash = "sha256-2iGUe3Wm8wa/8uj1U3U0U4p6jGKUJ4V0M9JMFMvU1j4=";
 
   nativeBuildInputs = [
     installShellFiles
