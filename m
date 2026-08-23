From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-bindata-assetfs: fix version, use structuredAttrs
Date: Sun, 23 Aug 2026 00:06:45 +0000
Message-ID: <555554.patch.ef553fa8b557@nixpkgs.nixlore.dev>
In-Reply-To: <555554@nixpkgs.nixlore.dev>
References: <555554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555554/commits/ef553fa8b55744cff06f09f121b7727ab073b94a
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-bindata-assetfs/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-bindata-assetfs/package.nix b/pkgs/by-name/go/go-bindata-assetfs/package.nix
index 0566b29f7676..221c3d84d387 100644
--- a/pkgs/by-name/go/go-bindata-assetfs/package.nix
+++ b/pkgs/by-name/go/go-bindata-assetfs/package.nix
@@ -6,7 +6,9 @@
 
 buildGoModule {
   pname = "go-bindata-assetfs";
-  version = "unstable-2022-04-12";
+  version = "1.0.1-unstable-2022-04-12";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "elazarl";
