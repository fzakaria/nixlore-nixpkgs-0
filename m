From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spiffe-helper: 0.12.2 -> 0.12.3
Date: Wed, 28 Oct 2026 09:03:48 +0000
Message-ID: <579973.patch.9732894435bd@nixpkgs.nixlore.dev>
In-Reply-To: <579973@nixpkgs.nixlore.dev>
References: <579973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579973/commits/9732894435bdb35e9a6708b5877bdec6b07daf65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spiffe-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spiffe-helper/package.nix b/pkgs/by-name/sp/spiffe-helper/package.nix
index 987a74a4f599..1ec5fa31729b 100644
--- a/pkgs/by-name/sp/spiffe-helper/package.nix
+++ b/pkgs/by-name/sp/spiffe-helper/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "spiffe-helper";
-  version = "0.12.2";
+  version = "0.12.3";
 
   src = fetchFromGitHub {
     owner = "spiffe";
     repo = "spiffe-helper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MT4VSB9EO8asWvakhGJT5TBQUyn/otVZDQygjFU1bkA=";
+    hash = "sha256-Wg9Ijtf9iwua/CPKd/iCw638qL30RlAGAbE1FLSiTfY=";
   };
 
-  vendorHash = "sha256-qmr/Xm720pUiFsNW8AbYOCeaawR+Ghlyhr1isD2lyGg=";
+  vendorHash = "sha256-m0leI9dGckceaiFPG7l+oNg3cxRbhk0ZpdD9M3EvxSI=";
 
   ldflags = [
     "-s"
