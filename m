From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistral-common: 1.8.8 -> 1.10.0
Date: Sat, 07 Feb 2026 22:45:26 +0000
Message-ID: <488111.patch.bf8cba9f3d73@nixpkgs.nixlore.dev>
In-Reply-To: <488111@nixpkgs.nixlore.dev>
References: <488111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488111/commits/bf8cba9f3d73e28a6fdfd073dc35c48d71eb0008
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistral-common/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
index 227ea66cd923..a88bdbcd8b08 100644
--- a/pkgs/development/python-modules/mistral-common/default.nix
+++ b/pkgs/development/python-modules/mistral-common/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "mistral-common";
-  version = "1.8.8";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-common";
     tag = "v${version}";
-    hash = "sha256-rvW2idAqdCZi7+DsHJXczJKbfceZQ4lQyHScLOqxFIc=";
+    hash = "sha256-If0nukwe/9W4i42S+lE52lT/AU77VK0S9LKG1AyWzjA=";
   };
 
   build-system = [ setuptools ];
