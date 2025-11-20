From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] obfs4: add defelo as maintainer
Date: Thu, 20 Nov 2025 15:41:04 +0000
Message-ID: <463509.patch.ed62db67488b@nixpkgs.nixlore.dev>
In-Reply-To: <463509@nixpkgs.nixlore.dev>
References: <463509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463509/commits/ed62db67488b26ed78eb12e10f3ce9417918ae29
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c536439a556aa5c5eda514275b279be6b434a416)
---
 pkgs/by-name/ob/obfs4/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obfs4/package.nix b/pkgs/by-name/ob/obfs4/package.nix
index 7d009812c4eb..d76dfda935b1 100644
--- a/pkgs/by-name/ob/obfs4/package.nix
+++ b/pkgs/by-name/ob/obfs4/package.nix
@@ -68,7 +68,10 @@ buildGoModule (finalAttrs: {
       bsd3
       gpl3
     ];
-    maintainers = with lib.maintainers; [ thoughtpolice ];
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      defelo
+    ];
     mainProgram = "lyrebird";
   };
 })
