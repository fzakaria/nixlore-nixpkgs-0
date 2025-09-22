From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwmenu: 0.2.0 -> 0.3.0
Date: Mon, 22 Sep 2025 21:01:03 +0000
Message-ID: <445332.patch.a21e620a2b8f@nixpkgs.nixlore.dev>
In-Reply-To: <445332@nixpkgs.nixlore.dev>
References: <445332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445332/commits/a21e620a2b8f194ab1a9328eedcb0cdf944a5d35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwmenu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iw/iwmenu/package.nix b/pkgs/by-name/iw/iwmenu/package.nix
index 3af0857cf1c1..fffb931cb033 100644
--- a/pkgs/by-name/iw/iwmenu/package.nix
+++ b/pkgs/by-name/iw/iwmenu/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "iwmenu";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "e-tho";
     repo = "iwmenu";
     tag = "v${version}";
-    hash = "sha256-F1w2Lp0/iXUHh0PXAZ/wD78C2uVtAcWlEKqBI5I/hnE=";
+    hash = "sha256-Xge7olQxXrdLvtXrjOCEf4/maGmQa/OSQ38KqrOWvoY=";
   };
 
-  cargoHash = "sha256-NjA8n11pOytXsotEQurYxDHPhwXG5vpdlyscmVUIzfA=";
+  cargoHash = "sha256-yi42BrdcAVEbkvPOyi4VxWO6F0x7vbjLZ/hLqWdeIn0=";
 
   meta = {
     homepage = "https://github.com/e-tho/iwmenu";
