From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sklearn2pmml: 0.132.0 -> 0.133.1
Date: Thu, 20 Aug 2026 01:43:58 +0000
Message-ID: <554560.patch.3bbbd26f4afd@nixpkgs.nixlore.dev>
In-Reply-To: <554560@nixpkgs.nixlore.dev>
References: <554560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554560/commits/3bbbd26f4afd1cf2bdd2cfcd5f89140ced486b8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sklearn2pmml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sklearn2pmml/default.nix b/pkgs/development/python-modules/sklearn2pmml/default.nix
index fa7c9ccc3377..b3b9b296edf3 100644
--- a/pkgs/development/python-modules/sklearn2pmml/default.nix
+++ b/pkgs/development/python-modules/sklearn2pmml/default.nix
@@ -33,14 +33,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "sklearn2pmml";
-  version = "0.132.0";
+  version = "0.133.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpmml";
     repo = "sklearn2pmml";
     tag = finalAttrs.version;
-    hash = "sha256-86nsTPmHVolQzyqK58QEFJJ77l4OFEhmmGD1AbaJbGg=";
+    hash = "sha256-Ld0db/5M6TWgCJbXVwqh9ep8Jb9kKkjwhz+NRFn0mdk=";
   };
 
   postPatch = ''
