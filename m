From: "Yolsh" <146455868+Yolsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chnged to specify python 3.13 as 3.13. breaks version 3.7.0 of minted
Date: Thu, 12 Nov 2026 15:44:20 +0000
Message-ID: <587243.patch.7fc702df678a@nixpkgs.nixlore.dev>
In-Reply-To: <587243@nixpkgs.nixlore.dev>
References: <587243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587243/commits/7fc702df678a4f2b7081ecb64d6af24fd6e14850
X-GitHub-Login: Yolsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index 80f2051d0ba7..b3f414c10686 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -8,7 +8,7 @@
   bash,
   jdk,
   perl,
-  python3,
+  python313,
   ruby,
   snobol4,
   tk,
@@ -176,7 +176,7 @@ let
   extToInput = {
     jar = jdk;
     lua = texliveBinaries.luatex;
-    py = python3;
+    py = python313;
     rb = ruby;
     sno = snobol4;
     tcl = tk;
