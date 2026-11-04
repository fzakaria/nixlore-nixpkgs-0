From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slumber: 5.4.3 -> 5.4.4
Date: Wed, 04 Nov 2026 06:23:04 +0000
Message-ID: <583016.patch.f5325a2d7fe8@nixpkgs.nixlore.dev>
In-Reply-To: <583016@nixpkgs.nixlore.dev>
References: <583016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583016/commits/f5325a2d7fe831ecfc893bf52a2a36d8804da9b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slumber/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slumber/package.nix b/pkgs/by-name/sl/slumber/package.nix
index f5634329a815..28e543b8cf2b 100644
--- a/pkgs/by-name/sl/slumber/package.nix
+++ b/pkgs/by-name/sl/slumber/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "slumber";
-  version = "5.4.3";
+  version = "5.4.4";
 
   src = fetchFromGitHub {
     owner = "LucasPickering";
     repo = "slumber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rWYJruIcaEfFZpx5k4lJetOmM4pE1bk/njAh5ZHDVuc=";
+    hash = "sha256-hx2JHuQ8CPWSgQ8yPUs+CymCmWnl2H2FyLwuo/m9xv0=";
   };
 
-  cargoHash = "sha256-CS9HnycoJhMKyKWEA2cx+atb1u9OKgnMWcAs2pVNKLY=";
+  cargoHash = "sha256-9iA60MSiKMojmPppyyuLV1UVHM76teygOY3fxwMIkrg=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
