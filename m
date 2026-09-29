From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crewai: 1.15.18 -> 1.15.23
Date: Tue, 29 Sep 2026 10:08:42 +0000
Message-ID: <568202.patch.6fc40f2fc318@nixpkgs.nixlore.dev>
In-Reply-To: <568202@nixpkgs.nixlore.dev>
References: <568202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568202/commits/6fc40f2fc318cb1cc0ff8623e234e5f8cddc91fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 22ba8bb51314..bb3b0e36acd4 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -59,7 +59,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.15.18";
+  version = "1.15.23";
   pyproject = true;
   __structuredAttrs = true;
 
