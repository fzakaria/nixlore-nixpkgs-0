From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokego: 0.5.9 -> 0.6.0
Date: Mon, 21 Sep 2026 16:11:23 +0000
Message-ID: <565597.patch.f60226759325@nixpkgs.nixlore.dev>
In-Reply-To: <565597@nixpkgs.nixlore.dev>
References: <565597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565597/commits/f6022675932599d0eb206f0d94a7d79d07a8f34e
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pokego/package.nix b/pkgs/by-name/po/pokego/package.nix
index 07ac8082c5f3..0bfc85a38c1c 100644
--- a/pkgs/by-name/po/pokego/package.nix
+++ b/pkgs/by-name/po/pokego/package.nix
@@ -10,17 +10,17 @@
 
 buildGo127Module (finalAttrs: {
   pname = "pokego";
-  version = "0.5.9";
+  version = "0.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rubiin";
     repo = "pokego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0FMntKhy3HIXY8dHgQtGw1s3EEBX1DM6mPeb8caqTso=";
+    hash = "sha256-0zlOyEsgdFmWzQg8/O9VYkM5kZM3c63DHH9rqhLhG70=";
   };
 
-  vendorHash = "sha256-Sa3fqzEYRT6oU7Uw8FTCG2ZQDbe2xRcray/Js1iEz3s=";
+  vendorHash = "sha256-7K17JaXFsjf163g5PXCb5ng2gYdotnZ2IDKk8KFjNj0=";
 
   doCheck = false;
 
