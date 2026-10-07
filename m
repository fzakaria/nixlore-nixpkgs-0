From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.samsung-exlink: 1.1.1 -> 1.1.2
Date: Wed, 07 Oct 2026 12:24:06 +0000
Message-ID: <571296.patch.9e0862532b0f@nixpkgs.nixlore.dev>
In-Reply-To: <571296@nixpkgs.nixlore.dev>
References: <571296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571296/commits/9e0862532b0fc46e34358eb919bdb4e22bd33972
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/samsung-exlink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/samsung-exlink/default.nix b/pkgs/development/python-modules/samsung-exlink/default.nix
index fe77b6385127..e5ce1be4ef59 100644
--- a/pkgs/development/python-modules/samsung-exlink/default.nix
+++ b/pkgs/development/python-modules/samsung-exlink/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "samsung-exlink";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "samsung-exlink";
     tag = finalAttrs.version;
-    hash = "sha256-JnuHinva05/nG93qNYojIe6c/UkjrN2y16Cwi1BnQQM=";
+    hash = "sha256-/WaMuB31N8b6I5+A0vuQ260XJmP4HuQdrHlJiVsNTYA=";
   };
 
   postPatch = ''
