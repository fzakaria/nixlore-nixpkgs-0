From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libimagequant: enable structuredAttrs
Date: Tue, 13 Oct 2026 22:56:47 +0000
Message-ID: <573817.patch.f6e36e99cb62@nixpkgs.nixlore.dev>
In-Reply-To: <573817@nixpkgs.nixlore.dev>
References: <573817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573817/commits/f6e36e99cb62693b51c32ba66f0194ebb32196d2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libimagequant/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libimagequant/package.nix b/pkgs/by-name/li/libimagequant/package.nix
index d9920927a8ce..6c0b0c7ae95e 100644
--- a/pkgs/by-name/li/libimagequant/package.nix
+++ b/pkgs/by-name/li/libimagequant/package.nix
@@ -17,6 +17,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libimagequant";
   version = "4.4.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ImageOptim";
     repo = "libimagequant";
