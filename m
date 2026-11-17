From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fritz-exporter: 4.0.1 -> 4.0.3
Date: Tue, 17 Nov 2026 14:55:35 +0000
Message-ID: <589546.patch.c4254c9409f3@nixpkgs.nixlore.dev>
In-Reply-To: <589546@nixpkgs.nixlore.dev>
References: <589546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589546/commits/c4254c9409f3226b4c66fb45a3463538da412e31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fritz-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fritz-exporter/package.nix b/pkgs/by-name/fr/fritz-exporter/package.nix
index a2a11501d95e..4246be6147de 100644
--- a/pkgs/by-name/fr/fritz-exporter/package.nix
+++ b/pkgs/by-name/fr/fritz-exporter/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fritz-exporter";
-  version = "4.0.1";
+  version = "4.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdreker";
     repo = "fritz_exporter";
     tag = "fritzexporter-v${finalAttrs.version}";
-    hash = "sha256-zvmQGtBfRMsmUfLh51xqxpSfVzyJQIlJWqm/ozPXr7A=";
+    hash = "sha256-bt5ab3ozAISsM3NiUiOHhFdwXtopKaops3jps7Bu7UQ=";
   };
 
   postPatch = ''
