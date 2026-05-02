From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spotdl: 4.4.3 -> 4.4.4
Date: Sat, 02 May 2026 04:45:30 +0000
Message-ID: <515743.patch.bb642659a85e@nixpkgs.nixlore.dev>
In-Reply-To: <515743@nixpkgs.nixlore.dev>
References: <515743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515743/commits/bb642659a85ef0f3dca21f7fb0788a20e4c0cfb9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spotDL/spotify-downloader/compare/v4.4.3...v4.4.4

Changelog: https://github.com/spotDL/spotify-downloader/releases/tag/v4.4.4
---
 pkgs/by-name/sp/spotdl/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spotdl/package.nix b/pkgs/by-name/sp/spotdl/package.nix
index f371f96ab698..7abb861e6d2e 100644
--- a/pkgs/by-name/sp/spotdl/package.nix
+++ b/pkgs/by-name/sp/spotdl/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "spotdl";
-  version = "4.4.3";
+  version = "4.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spotDL";
     repo = "spotify-downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-opbbcYjsR+xuo2uQ7Ic/2+BfkiwdEe1xD/whRonDBWo=";
+    hash = "sha256-GKkkYA1Z6YsthIKE8Hf/vKRHU7kPCKabOh28i/JSSOc=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -26,11 +26,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     with python3Packages;
     [
       beautifulsoup4
+      datastar-py
       fastapi
+      jinja2
       mutagen
       platformdirs
       pydantic
       pykakasi
+      python-multipart
       python-slugify
       pytube
       rapidfuzz
