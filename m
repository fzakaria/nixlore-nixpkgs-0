From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aiovban-pyaudio: fix build
Date: Fri, 13 Nov 2026 05:49:31 +0000
Message-ID: <587521.patch.8b62a17d651b@nixpkgs.nixlore.dev>
In-Reply-To: <587521@nixpkgs.nixlore.dev>
References: <587521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587521/commits/8b62a17d651b1bbfe44eba43657926eeb8b007ea
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiovban-pyaudio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiovban-pyaudio/default.nix b/pkgs/development/python-modules/aiovban-pyaudio/default.nix
index a246719cbe0c..69bf39461e93 100644
--- a/pkgs/development/python-modules/aiovban-pyaudio/default.nix
+++ b/pkgs/development/python-modules/aiovban-pyaudio/default.nix
@@ -10,7 +10,8 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovban-pyaudio";
-  inherit (aiovban) version pyproject src;
+  version = "0.2.8";
+  inherit (aiovban) pyproject src;
 
   sourceRoot = "${aiovban.src.name}/aiovban_pyaudio";
 
