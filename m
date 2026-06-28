From: "pengo" <pbalternates@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.foundrytools: 0.1.5 -> 0.1.6
Date: Sun, 28 Jun 2026 03:35:55 +0000
Message-ID: <536189.patch.ad2ab330ff0d@nixpkgs.nixlore.dev>
In-Reply-To: <536189@nixpkgs.nixlore.dev>
References: <536189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536189/commits/ad2ab330ff0d7357362954e6be62492e5ea4317c
X-GitHub-Login: pengolord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/foundrytools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/foundrytools/default.nix b/pkgs/development/python-modules/foundrytools/default.nix
index 4966e9a45dba..94a3e5069eba 100644
--- a/pkgs/development/python-modules/foundrytools/default.nix
+++ b/pkgs/development/python-modules/foundrytools/default.nix
@@ -19,14 +19,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "foundrytools";
-  version = "0.1.5";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ftCLI";
     repo = "FoundryTools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dmMu9FTr754ax6dSfz1cn/CgmMVbEECQgyZaW+66UrU=";
+    hash = "sha256-E0sJ/shudZTvkB8be5KsPJDmCoytv2notrrNT9nDF0I=";
   };
 
   build-system = [
