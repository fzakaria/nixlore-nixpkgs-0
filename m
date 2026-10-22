From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioipp: 0.20.0 -> 0.21.0
Date: Thu, 22 Oct 2026 00:58:43 +0000
Message-ID: <577145.patch.fe6437fc0f38@nixpkgs.nixlore.dev>
In-Reply-To: <577145@nixpkgs.nixlore.dev>
References: <577145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577145/commits/fe6437fc0f3876b946de43afb793ba948c063295
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioipp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioipp/default.nix b/pkgs/development/python-modules/aioipp/default.nix
index 69a6d1f5a70b..503500b15a6f 100644
--- a/pkgs/development/python-modules/aioipp/default.nix
+++ b/pkgs/development/python-modules/aioipp/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioipp";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "brianegge";
     repo = "aioipp";
     tag = finalAttrs.version;
-    hash = "sha256-ircGvIr4GXGdCc1EL5EZQde+/MGf+8gggEm4lmuyfOo=";
+    hash = "sha256-v/99CJiQhzUQhwcwBN/SfqL1VDdkJqjEX+j8fzx0EmE=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
