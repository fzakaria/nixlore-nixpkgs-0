From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apl387: 0-unstable-2025-12-13 -> 2026-08-17
Date: Sat, 22 Aug 2026 22:58:14 +0000
Message-ID: <555534.patch.bd500bef6e57@nixpkgs.nixlore.dev>
In-Reply-To: <555534@nixpkgs.nixlore.dev>
References: <555534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555534/commits/bd500bef6e57c3606a2a5f17968a4b7d577a70e6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apl387/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apl387/package.nix b/pkgs/by-name/ap/apl387/package.nix
index 2e776e644600..3054520d068a 100644
--- a/pkgs/by-name/ap/apl387/package.nix
+++ b/pkgs/by-name/ap/apl387/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "apl387";
-  version = "0-unstable-2025-12-13";
+  version = "2026-08-17";
 
   src = fetchFromGitHub {
     owner = "dyalog";
     repo = "APL387";
-    rev = "60ff47a728ee043f878dc2ed801d53e29fcebe9d";
-    hash = "sha256-VyO+7PUYcmmhbFVAW37yvWQLUpt0K/ihA/JGmbt+4Uk=";
+    tag = finalAttrs.version;
+    hash = "sha256-KeXZOX5ZSZjhrgN54w2yHpiOhTnk9NU3F8jh/AR1l44=";
   };
 
   nativeBuildInputs = [
