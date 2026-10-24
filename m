From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fritz-exporter: 3.5.1 -> 4.0.0
Date: Sat, 24 Oct 2026 21:43:09 +0000
Message-ID: <578523.patch.a23e7f9a4528@nixpkgs.nixlore.dev>
In-Reply-To: <578523@nixpkgs.nixlore.dev>
References: <578523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578523/commits/a23e7f9a45284d026c0d5ac69e26ce88cea86826
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fritz-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fritz-exporter/package.nix b/pkgs/by-name/fr/fritz-exporter/package.nix
index e42f35c3171b..700653bbfe68 100644
--- a/pkgs/by-name/fr/fritz-exporter/package.nix
+++ b/pkgs/by-name/fr/fritz-exporter/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fritz-exporter";
-  version = "3.5.1";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdreker";
     repo = "fritz_exporter";
     tag = "fritzexporter-v${finalAttrs.version}";
-    hash = "sha256-IFTaBPv8sXeynGCr9R4ahfuGdl9wyULt0f6S6Acaqcs=";
+    hash = "sha256-Nrj9DoqqhVvaualvy0+YjMPKDVrP/6GvIvVtLfjluEc=";
   };
 
   postPatch = ''
