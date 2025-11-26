From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.music-assistant-client: 1.2.4 -> 1.3.2
Date: Wed, 26 Nov 2025 22:32:41 +0000
Message-ID: <465408.patch.64a74513a6f0@nixpkgs.nixlore.dev>
In-Reply-To: <465408@nixpkgs.nixlore.dev>
References: <465408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465408/commits/64a74513a6f03c7e3e92b79a6497517732a6ddf9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/client/compare/1.2.4...1.3.2

Changelog: https://github.com/music-assistant/client/releases/tag/1.3.2
---
 .../python-modules/music-assistant-client/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/music-assistant-client/default.nix b/pkgs/development/python-modules/music-assistant-client/default.nix
index b39665c664d6..92189df1ff8d 100644
--- a/pkgs/development/python-modules/music-assistant-client/default.nix
+++ b/pkgs/development/python-modules/music-assistant-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "music-assistant-client";
-  version = "1.2.4";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "client";
     tag = version;
-    hash = "sha256-0NgV/xa8jF+j+oIZllgT7UI4MRsP3vTDarluLgtSZwI=";
+    hash = "sha256-7u7P3uYFxx1UFzPIOgo0fCEEJrEEdBbBE7INhinkgLQ=";
   };
 
   postPatch = ''
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python client to interact with the Music Assistant Server API";
     homepage = "https://github.com/music-assistant/client";
-    changelog = "https://github.com/music-assistant/client/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/music-assistant/client/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
