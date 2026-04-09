From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lichess-bot: 2026.3.29.1 -> 2026.4.3.1
Date: Thu, 09 Apr 2026 00:47:40 +0000
Message-ID: <508143.patch.c6beaaf902f0@nixpkgs.nixlore.dev>
In-Reply-To: <508143@nixpkgs.nixlore.dev>
References: <508143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508143/commits/c6beaaf902f0f083fa1c54b0e14f8883816aac50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-bot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index 953c6a2ebd08..3e3901b78ae3 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "lichess-bot";
-  version = "2026.3.29.1";
+  version = "2026.4.3.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "lichess-bot-devs";
     repo = "lichess-bot";
-    rev = "bfd5e5e1005be7c5c4a7c880b6981c7e265fc066";
-    hash = "sha256-ZsrepZLbIJEqbxyads+nFeO+FPFQ7H56wE6eaT79Fys=";
+    rev = "98c70bbd693e12eafe1eff40996fb61c08c60ddb";
+    hash = "sha256-GpnplQ+MQdA+RrLKaq2JO7TQjJY1jWGxSu/Kbg5bBEo=";
   };
 
   propagatedBuildInputs = with python3Packages; [
