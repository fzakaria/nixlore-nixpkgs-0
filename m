From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crewai: 1.15.15 -> 1.15.16
Date: Wed, 19 Aug 2026 19:34:54 +0000
Message-ID: <554434.patch.243dc5372cef@nixpkgs.nixlore.dev>
In-Reply-To: <554434@nixpkgs.nixlore.dev>
References: <554434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554434/commits/243dc5372cefd949f8e7bbfa57341609228255f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 7dca7f23ab34..c921e5a1db5f 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -59,7 +59,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.15.15";
+  version = "1.15.16";
   pyproject = true;
   __structuredAttrs = true;
 
