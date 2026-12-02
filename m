From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paperless-ngx-erechnung: 0.1.4 -> 0.1.5
Date: Wed, 02 Dec 2026 12:06:25 +0000
Message-ID: <596575.patch.e636c47a939c@nixpkgs.nixlore.dev>
In-Reply-To: <596575@nixpkgs.nixlore.dev>
References: <596575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596575/commits/e636c47a939c253be127397ad3ac8f0822e24d53
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitbetterde/paperless-ngx-erechnung/compare/v0.1.4...v0.1.5

Changelog: https://github.com/bitbetterde/paperless-ngx-erechnung/releases/tag/v0.1.5
(cherry picked from commit 58b508548972a5de24b7e3cfc5a3848cf6e958d7)
---
 .../python-modules/paperless-ngx-erechnung/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix b/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix
index cd473e47a49e..fa2f8dd43f08 100644
--- a/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix
+++ b/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "paperless-ngx-erechnung";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bitbetterde";
     repo = "paperless-ngx-erechnung";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ArQwZlAYOtlSdGzSanRo4tCT1DKrGaL/PLEJsWYRMq4=";
+    hash = "sha256-disuK/UcJKMaGcFPjApjCG/V0EDFMYjQKHm7MlZfJ9Q=";
   };
 
   postPatch = ''
