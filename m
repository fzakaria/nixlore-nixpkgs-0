From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/52] nsz: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:25 +0000
Message-ID: <514227.patch.247241e326bc@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/247241e326bc1c5b24db29b3c787bd02d8433071
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1331a9ca12ed..1818e65a1e7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1873,7 +1873,7 @@ with pkgs;
 
   nixpkgs-pytools = with python3Packages; toPythonApplication nixpkgs-pytools;
 
-  nsz = with python3.pkgs; toPythonApplication nsz;
+  nsz = with python3Packages; toPythonApplication nsz;
 
   ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
 
