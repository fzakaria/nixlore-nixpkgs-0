From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/52] actdiag: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:16 +0000
Message-ID: <514227.patch.f8d067732b14@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/f8d067732b142982f77e11e328f7fbb50fee457c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95424fa4b557..b095d7c1b217 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1026,7 +1026,7 @@ with pkgs;
 
   acquire = with python3Packages; toPythonApplication acquire;
 
-  actdiag = with python3.pkgs; toPythonApplication actdiag;
+  actdiag = with python3Packages; toPythonApplication actdiag;
 
   opnplug = adlplug.override { type = "OPN"; };
 
