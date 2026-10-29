From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.idasen: 0.13.1 -> 0.14.0
Date: Thu, 29 Oct 2026 12:38:41 +0000
Message-ID: <580495.patch.0a8e33998cc7@nixpkgs.nixlore.dev>
In-Reply-To: <580495@nixpkgs.nixlore.dev>
References: <580495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580495/commits/0a8e33998cc7029fd71657b56e4ba88092289664
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/idasen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/idasen/default.nix b/pkgs/development/python-modules/idasen/default.nix
index 057c975b885e..301c3bdd5d47 100644
--- a/pkgs/development/python-modules/idasen/default.nix
+++ b/pkgs/development/python-modules/idasen/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "idasen";
-  version = "0.13.1";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "newAM";
     repo = "idasen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ejKfXAVvHyWIkg06XqC2pKJjpPuOgHEciPzBb/TGiSU=";
+    hash = "sha256-COxI97ndHbAiIjRs78jyIN4la8n52wi1AyeXMVQXhA4=";
   };
 
   build-system = [ setuptools ];
