From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.devtools: remove superfluous use of `pname`
Date: Sun, 11 Oct 2026 22:44:15 +0000
Message-ID: <572997.patch.85ec9f0b419c@nixpkgs.nixlore.dev>
In-Reply-To: <572997@nixpkgs.nixlore.dev>
References: <572997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572997/commits/85ec9f0b419c82e507a8441ede731e59b825cd74
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/277994
---
 pkgs/development/python-modules/devtools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
index 06fedf67189e..db55a74c08cd 100644
--- a/pkgs/development/python-modules/devtools/default.nix
+++ b/pkgs/development/python-modules/devtools/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "samuelcolvin";
-    repo = "python-${pname}";
+    repo = "python-devtools";
     tag = "v${version}";
     hash = "sha256-uy8DIP0szpo1gCm88GR32QOHZqtIQSpuxK63UNMFsn8=";
   };
