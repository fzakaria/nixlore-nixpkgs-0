From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ggshield: 1.52.2 -> 1.53.0
Date: Fri, 28 Aug 2026 14:22:15 +0000
Message-ID: <557402.patch.7bbb93605867@nixpkgs.nixlore.dev>
In-Reply-To: <557402@nixpkgs.nixlore.dev>
References: <557402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557402/commits/7bbb936058673a1a702eba2416480b712d44dfc9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GitGuardian/ggshield/blob/v1.53.0/CHANGELOG.md
---
 pkgs/by-name/gg/ggshield/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gg/ggshield/package.nix b/pkgs/by-name/gg/ggshield/package.nix
index a7ab96e14f37..7332b8404aac 100644
--- a/pkgs/by-name/gg/ggshield/package.nix
+++ b/pkgs/by-name/gg/ggshield/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ggshield";
-  version = "1.52.2";
+  version = "1.53.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "ggshield";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bz3R1ylmkaYF3Wt/ylzeE2IsWKvZ8bmoF39Xu4tVzFU=";
+    hash = "sha256-1LyO5zcd5ueiWSZcwel5JqhdS9UKtESoNxYyY9z+Rbc=";
   };
 
   pythonRelaxDeps = true;
@@ -44,6 +44,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     tomli
     truststore
     typing-extensions
+    unearth
     urllib3
   ];
 
