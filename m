From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tweag-credential-helper: 0.0.9 -> 1.0.1
Date: Sat, 31 Oct 2026 21:08:22 +0000
Message-ID: <581539.patch.f09295ad5df1@nixpkgs.nixlore.dev>
In-Reply-To: <581539@nixpkgs.nixlore.dev>
References: <581539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581539/commits/f09295ad5df11caf294d41353ed46bbaf66277e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/tweag-credential-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/tweag-credential-helper/package.nix b/pkgs/by-name/tw/tweag-credential-helper/package.nix
index 74edc89c1318..f36b2ddaff3e 100644
--- a/pkgs/by-name/tw/tweag-credential-helper/package.nix
+++ b/pkgs/by-name/tw/tweag-credential-helper/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tweag-credential-helper";
-  version = "0.0.9";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "tweag";
     repo = "credential-helper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7Aja88JAhBIL5m1I7GEVjHnVA1rAoAr/7JN8GVQ90w8=";
+    hash = "sha256-zgbgOFgKKcRd2nWFukDN7HyAj19BorCZ1tzVFP2vymo=";
   };
 
-  vendorHash = "sha256-LVXHCRgRop2wdNU/NG5FFVYf5iiQRSPoRSX7B7r2tuI=";
+  vendorHash = "sha256-MDkn9pqvZaYcGdDibXZbrmgu44tK8pSMcaJoRONjUWI=";
 
   env.CGO_ENABLED = "0";
   ldflags = [
