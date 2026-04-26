From: "nuexq" <nuexqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shipwright: fix source hash mismatch
Date: Sun, 26 Apr 2026 21:40:14 +0000
Message-ID: <513791.patch.214ed6d17ee4@nixpkgs.nixlore.dev>
In-Reply-To: <513791@nixpkgs.nixlore.dev>
References: <513791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513791/commits/214ed6d17ee4aa4f4b8dd15680ecd3797133422d
X-GitHub-Login: nuexq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shipwright/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 354e05f6beae..6315867c2555 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "harbourmasters";
     repo = "shipwright";
     tag = finalAttrs.version;
-    hash = "sha256-hQxYKZi6YJPittwes3sUZySChPBdGTz0GADbqgfjP5M=";
+    hash = "sha256-jTKhvyFaP59+T85CI7IteMABggOt6WVvQJ1vbSz1ops=";
     fetchSubmodules = true;
     deepClone = true;
     postFetch = ''
