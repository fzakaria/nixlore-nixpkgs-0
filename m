From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intelli-shell: 3.4.6 -> 3.4.7
Date: Wed, 28 Oct 2026 07:55:31 +0000
Message-ID: <579959.patch.9c2020bf261f@nixpkgs.nixlore.dev>
In-Reply-To: <579959@nixpkgs.nixlore.dev>
References: <579959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579959/commits/9c2020bf261f653076cda82ddf56e28c0e269955
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intelli-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
index 3720e82f4bca..9c4c137992fa 100644
--- a/pkgs/by-name/in/intelli-shell/package.nix
+++ b/pkgs/by-name/in/intelli-shell/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "intelli-shell";
-  version = "3.4.6";
+  version = "3.4.7";
 
   src = fetchFromGitHub {
     owner = "lasantosr";
     repo = "intelli-shell";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HWoJBgNzbUYlbzX9g9W2FjJRddTJWZ/UZfpD8AGDA24=";
+    hash = "sha256-nHGCz1Qww17H03NjFUxavTwE177/5PU8j0x5Ul7JsMw=";
   };
 
-  cargoHash = "sha256-5Vfreda635qyG9I9IQsp1cLLzpMJw0cKdgLc7wSV8w4=";
+  cargoHash = "sha256-4pCujsNA5kSQcT9yZB7D0wWaeCgx4Yh1ckC2GrLOxG8=";
 
   nativeBuildInputs = [
     pkg-config
