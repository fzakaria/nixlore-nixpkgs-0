From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cfait: 1.2.0 -> 1.2.1
Date: Sat, 17 Oct 2026 11:59:00 +0000
Message-ID: <575223.patch.31443b984198@nixpkgs.nixlore.dev>
In-Reply-To: <575223@nixpkgs.nixlore.dev>
References: <575223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575223/commits/31443b984198c24c9c0d53728dea8abffbc10a22
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
index c69ead69f1ed..1d83c4f3b948 100644
--- a/pkgs/by-name/cf/cfait/package.nix
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -10,17 +10,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cfait";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitea {
     domain = "git.disroot.org";
     owner = "trougnouf";
     repo = "cfait";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AB9bGo+C7ySM0EodoHLxpcxKPEK6ytFaiWgnXLi5FSg=";
+    hash = "sha256-Y5O6+bsfoNC52+YTgptfH8Rv7IORN/m2MwzXh39ofXk=";
   };
 
-  cargoHash = "sha256-pSXujSOdK51LjT3MaVXR1V7FmrJs2o3O5y/mZmAXxag=";
+  cargoHash = "sha256-t+Ppfw+Zx1fXOksm9IXxrvR6Qoy9bhuEVGtcwrTwD00=";
 
   nativeBuildInputs = [ pkg-config ];
 
