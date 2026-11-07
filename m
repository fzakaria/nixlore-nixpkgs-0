From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dua: 2.46.0 -> 3.0.0
Date: Sat, 07 Nov 2026 02:33:14 +0000
Message-ID: <584244.patch.f0d028ee27ae@nixpkgs.nixlore.dev>
In-Reply-To: <584244@nixpkgs.nixlore.dev>
References: <584244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584244/commits/f0d028ee27ae8228435f9e4e71c48ac38592b4e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index b776294a5017..1f8d9897f0d2 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dua";
-  version = "2.46.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "Byron";
     repo = "dua-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NBuMHQIlTCnYFmmPW8sHQp0WADriIL8q9t05R7OUgUY=";
+    hash = "sha256-jmSeFlzJuopSWio9Q/2K92X9jG3Ftxpc6aD3WxHHMA4=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-Hw5LxWoew2CMA/FV+et7YzMZEP+G6R8GOigNwlHVo7M=";
+  cargoHash = "sha256-klLb6b0riGlvwJXNSEqVlHMHLLd7GlQV+jEuqlbPDHg=";
 
   checkFlags = [
     # Skip interactive tests
