From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/52] nixpkgs-pytools: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:24 +0000
Message-ID: <514227.patch.e5a7780d74a2@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/e5a7780d74a27b1ca812820c27e13d9f8c15677b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0383b7413e39..1331a9ca12ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1871,7 +1871,7 @@ with pkgs;
 
   nodepy-runtime = with python3Packages; toPythonApplication nodepy-runtime;
 
-  nixpkgs-pytools = with python3.pkgs; toPythonApplication nixpkgs-pytools;
+  nixpkgs-pytools = with python3Packages; toPythonApplication nixpkgs-pytools;
 
   nsz = with python3.pkgs; toPythonApplication nsz;
 
