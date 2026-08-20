From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.prefect: unpin apprise
Date: Thu, 20 Aug 2026 19:09:46 +0000
Message-ID: <554791.patch.00a022bdddec@nixpkgs.nixlore.dev>
In-Reply-To: <554791@nixpkgs.nixlore.dev>
References: <554791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554791/commits/00a022bdddec2d9b5a545ef635a4c6daeef0d532
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prefect/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 458baab4ad29..895d690c1edd 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -116,6 +116,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
+    "apprise"
     "certifi"
     "python-slugify"
     "websockets"
