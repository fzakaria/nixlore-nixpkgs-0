From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weblate: unpin django-appconf
Date: Tue, 11 Nov 2025 08:25:34 +0000
Message-ID: <460604.patch.e0ad7074b86b@nixpkgs.nixlore.dev>
In-Reply-To: <460604@nixpkgs.nixlore.dev>
References: <460604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460604/commits/e0ad7074b86b3bbd04a3310fe135e5f0b20be4cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 10f23f721c9b..69cda93b6f2b 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -64,6 +64,7 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "certifi"
+    "django-appconf"
   ];
 
   dependencies =
