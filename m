From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] houdini: update link to download requireFile
Date: Wed, 13 May 2026 12:25:59 +0000
Message-ID: <519775.patch.6f39241f3379@nixpkgs.nixlore.dev>
In-Reply-To: <519775@nixpkgs.nixlore.dev>
References: <519775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519775/commits/6f39241f3379cd976c0fd22af3da3a7af3454a76
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They make the houdini_launcher the standard way. I might need to look into packaging that too, since that's the quick way to install lab extensions.
---
 pkgs/by-name/ho/houdini/runtime.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/houdini/runtime.nix b/pkgs/by-name/ho/houdini/runtime.nix
index 06ed877f8ca7..21925c008649 100644
--- a/pkgs/by-name/ho/houdini/runtime.nix
+++ b/pkgs/by-name/ho/houdini/runtime.nix
@@ -6,7 +6,7 @@ callPackage ./runtime-build.nix rec {
   src = requireFile {
     name = "houdini-${version}-linux_x86_64_gcc11.2.tar.gz";
     hash = "sha256-bZmoH1NKQhhMAhIl3pTL7irUZ7HrOhS8R7GApLD5514=";
-    url = "https://www.sidefx.com/download/daily-builds/?production=true";
+    url = "https://www.sidefx.com/download/daily-builds/?show_launcher=false&production=true&linux=true";
   };
   outputHash = "sha256-/7ctlMUoyJdPdBQV7rRO9pWcg9bXcnMJsB9TN/Jo8QQ=";
 }
