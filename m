From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djhtml: 3.0.8 -> 3.0.9
Date: Sat, 16 Aug 2025 15:06:48 +0000
Message-ID: <434253.patch.f65c7e11f968@nixpkgs.nixlore.dev>
In-Reply-To: <434253@nixpkgs.nixlore.dev>
References: <434253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434253/commits/f65c7e11f9683221c8b8c85b5befa577d4d995c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djhtml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dj/djhtml/package.nix b/pkgs/by-name/dj/djhtml/package.nix
index 2f4f4be65d3d..7df9d94fbb2b 100644
--- a/pkgs/by-name/dj/djhtml/package.nix
+++ b/pkgs/by-name/dj/djhtml/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "djhtml";
-  version = "3.0.8";
+  version = "3.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rtts";
     repo = "djhtml";
     tag = version;
-    hash = "sha256-1bopV6mjwjXdoIN9i3An4NvSpeGcVlQ24nLLjP/UfQU=";
+    hash = "sha256-sQet4Znnp05Y9Cojyqk0cl7KGHDotq5d8IZlFEdDL/I=";
   };
 
   build-system = [ python3Packages.setuptools ];
