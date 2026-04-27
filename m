From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/52] beancount_2: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:53 +0000
Message-ID: <514227.patch.0ac32dff5c9a@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/0ac32dff5c9afd8ad4ef3081314860b97c304327
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad5244a33859..d55e4dbfd255 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10821,7 +10821,7 @@ with pkgs;
 
   beancount = with python3Packages; toPythonApplication beancount;
 
-  beancount_2 = with python3.pkgs; toPythonApplication beancount_2;
+  beancount_2 = with python3Packages; toPythonApplication beancount_2;
 
   beancount-black = with python3.pkgs; toPythonApplication beancount-black;
 
