From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsend-rs: 1.7.4 -> 1.7.5
Date: Tue, 03 Nov 2026 16:20:10 +0000
Message-ID: <582737.patch.585b06e1209f@nixpkgs.nixlore.dev>
In-Reply-To: <582737@nixpkgs.nixlore.dev>
References: <582737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582737/commits/585b06e1209f312cbc6e08340b64942d3b8e1682
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsend-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/windsend-rs/package.nix b/pkgs/by-name/wi/windsend-rs/package.nix
index 05d91f2bfc69..73a032d5f59d 100644
--- a/pkgs/by-name/wi/windsend-rs/package.nix
+++ b/pkgs/by-name/wi/windsend-rs/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "windsend-rs";
-  version = "1.7.4";
+  version = "1.7.5";
 
   src = fetchFromGitHub {
     owner = "doraemonkeys";
     repo = "WindSend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nsiCPaJlB6APxnmNMLaognwSrAyaDxPVa4L5Fwr2sKA=";
+    hash = "sha256-we/msDVdxf9V8H14R4Sa5HX0/dALutLN8TIRhbDRLsw=";
   };
 
-  cargoHash = "sha256-JX9b4mjOo7kPsk1nFnUZbFTMrHadVF9I9UyezPoYgHY=";
+  cargoHash = "sha256-q/BDHdS58j2Wa+Kq4XI1+Kh4oORog7CA57bMsV33Nws=";
 
   sourceRoot = "${finalAttrs.src.name}/windSend-rs";
 
