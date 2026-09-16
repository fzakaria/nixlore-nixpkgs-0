From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokego: 0.5.8 -> 0.5.9
Date: Wed, 16 Sep 2026 16:54:00 +0000
Message-ID: <563964.patch.dd16649fb05a@nixpkgs.nixlore.dev>
In-Reply-To: <563964@nixpkgs.nixlore.dev>
References: <563964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563964/commits/dd16649fb05a623e4b7cbfa1527edb3ea281dbd5
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pokego/package.nix b/pkgs/by-name/po/pokego/package.nix
index f24eee8758e0..4cc10e7c06bf 100644
--- a/pkgs/by-name/po/pokego/package.nix
+++ b/pkgs/by-name/po/pokego/package.nix
@@ -10,17 +10,17 @@
 
 buildGo127Module (finalAttrs: {
   pname = "pokego";
-  version = "0.5.8";
+  version = "0.5.9";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rubiin";
     repo = "pokego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pZGxE58Jfi7oRkYph36XEFXBsxctJ3wAD8YvjEp6l18=";
+    hash = "sha256-0FMntKhy3HIXY8dHgQtGw1s3EEBX1DM6mPeb8caqTso=";
   };
 
-  vendorHash = "sha256-Ip2GuQDOolMyDvfmXcJRlY2rMp1amS8owkqcNMOR1+Y=";
+  vendorHash = "sha256-Sa3fqzEYRT6oU7Uw8FTCG2ZQDbe2xRcray/Js1iEz3s=";
 
   doCheck = false;
 
