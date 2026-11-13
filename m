From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gollama: 2.0.6 -> 2.0.7
Date: Fri, 13 Nov 2026 14:57:07 +0000
Message-ID: <587717.patch.01748a2307a3@nixpkgs.nixlore.dev>
In-Reply-To: <587717@nixpkgs.nixlore.dev>
References: <587717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587717/commits/01748a2307a32297174fa9ef3ea3ef77737cd8db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gollama/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
index ea1fcbcdf66d..874ef662b3c8 100644
--- a/pkgs/by-name/go/gollama/package.nix
+++ b/pkgs/by-name/go/gollama/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gollama";
-  version = "2.0.6";
+  version = "2.0.7";
 
   src = fetchFromGitHub {
     owner = "sammcj";
     repo = "gollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dms7RlZAEEuO07Ayir7RoCThxzj6+odhqhCAF4+BFWQ=";
+    hash = "sha256-NoMWyIS4GMbphF5Pi508B/zOF2gkT/pskAXahZsDwc4=";
   };
 
-  vendorHash = "sha256-xpAAtJIJtETbDYwieLBI7L79SedeAOmYnHL9zq6l7Rs=";
+  vendorHash = "sha256-3mrbjz03+1mW44BrER4oBxYJPC50VMuOspR/7jOtI1g=";
 
   doCheck = false;
 
