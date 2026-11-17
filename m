From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.huum: 0.8.3 -> 0.8.4
Date: Tue, 17 Nov 2026 00:01:12 +0000
Message-ID: <589244.patch.50ed7dd66b06@nixpkgs.nixlore.dev>
In-Reply-To: <589244@nixpkgs.nixlore.dev>
References: <589244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589244/commits/50ed7dd66b0645f176564120cb35db0ccac92ac6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frwickst/pyhuum/compare/0.8.3...0.8.4

Changelog: https://github.com/frwickst/pyhuum/releases/tag/0.8.4
---
 pkgs/development/python-modules/huum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huum/default.nix b/pkgs/development/python-modules/huum/default.nix
index e39c743d82db..1f49351d2c04 100644
--- a/pkgs/development/python-modules/huum/default.nix
+++ b/pkgs/development/python-modules/huum/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huum";
-  version = "0.8.3";
+  version = "0.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frwickst";
     repo = "pyhuum";
     tag = finalAttrs.version;
-    hash = "sha256-f3ijcH9eou1upzBfvXNzrswFVoegSx81JxtlYVSnS6Q=";
+    hash = "sha256-dwHEgqPzqOmn3owzX6deRRSjDNcrjn/cnW9B+HjFdGM=";
   };
 
   build-system = [ poetry-core ];
