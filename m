From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aiovban-pyaudio: 0.2.8 -> 1.1.1
Date: Mon, 30 Nov 2026 13:14:21 +0000
Message-ID: <595559.patch.84210718710a@nixpkgs.nixlore.dev>
In-Reply-To: <595559@nixpkgs.nixlore.dev>
References: <595559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595559/commits/84210718710ac2c387bf4d463561817d1a5865ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiovban-pyaudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiovban-pyaudio/default.nix b/pkgs/development/python-modules/aiovban-pyaudio/default.nix
index 69bf39461e93..a8f55c4bf3fb 100644
--- a/pkgs/development/python-modules/aiovban-pyaudio/default.nix
+++ b/pkgs/development/python-modules/aiovban-pyaudio/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovban-pyaudio";
-  version = "0.2.8";
+  version = "1.1.1";
   inherit (aiovban) pyproject src;
 
   sourceRoot = "${aiovban.src.name}/aiovban_pyaudio";
