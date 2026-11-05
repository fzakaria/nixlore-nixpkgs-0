From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fritz-exporter: 4.0.0 -> 4.0.1
Date: Thu, 05 Nov 2026 14:47:25 +0000
Message-ID: <583643.patch.8c812d2e235c@nixpkgs.nixlore.dev>
In-Reply-To: <583643@nixpkgs.nixlore.dev>
References: <583643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583643/commits/8c812d2e235c685d4430ec81361437edb7b81d9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fritz-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fritz-exporter/package.nix b/pkgs/by-name/fr/fritz-exporter/package.nix
index 700653bbfe68..a2a11501d95e 100644
--- a/pkgs/by-name/fr/fritz-exporter/package.nix
+++ b/pkgs/by-name/fr/fritz-exporter/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fritz-exporter";
-  version = "4.0.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdreker";
     repo = "fritz_exporter";
     tag = "fritzexporter-v${finalAttrs.version}";
-    hash = "sha256-Nrj9DoqqhVvaualvy0+YjMPKDVrP/6GvIvVtLfjluEc=";
+    hash = "sha256-zvmQGtBfRMsmUfLh51xqxpSfVzyJQIlJWqm/ozPXr7A=";
   };
 
   postPatch = ''
