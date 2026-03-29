From: "Giacomo" <giacomogiorgianni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cortex-command-community-project
Date: Sun, 29 Mar 2026 18:14:19 +0000
Message-ID: <504771.patch.653af57f9164@nixpkgs.nixlore.dev>
In-Reply-To: <504771@nixpkgs.nixlore.dev>
References: <504771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504771/commits/653af57f9164304bc2d37d3b08ddc12b10aec199
X-GitHub-Login: mrbitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cortex-command-community-project/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
index 8d0fb953512e..92bb8731fae9 100644
--- a/pkgs/by-name/co/cortex-command-community-project/package.nix
+++ b/pkgs/by-name/co/cortex-command-community-project/package.nix
@@ -38,8 +38,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+# bug's not found unzip.h
   postPatch = ''
-      # bug's not found unzip.h
     substituteInPlace ./Source/System/System.cpp \
       --replace-fail '#include "unzip.h"' '#include "minizip/unzip.h"'
    '';
