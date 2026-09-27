From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfid: add eljamm as maintainer
Date: Sun, 27 Sep 2026 11:34:47 +0000
Message-ID: <567444.patch.393f08e2324e@nixpkgs.nixlore.dev>
In-Reply-To: <567444@nixpkgs.nixlore.dev>
References: <567444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567444/commits/393f08e2324ec18969736119d5f410f010f15a14
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
index 67d233a12a47..8486a9814095 100644
--- a/pkgs/by-name/pd/pdfid/package.nix
+++ b/pkgs/by-name/pd/pdfid/package.nix
@@ -38,7 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://blog.didierstevens.com/programs/pdf-tools/";
     license = lib.licenses.free;
     mainProgram = "pdfid";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ eljamm ];
     platforms = lib.platforms.unix;
   };
 })
