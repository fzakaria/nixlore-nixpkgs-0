From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bot-safe-agents: 1.1 -> 1.2
Date: Fri, 20 Mar 2026 03:17:09 +0000
Message-ID: <501508.patch.4fc62969ea27@nixpkgs.nixlore.dev>
In-Reply-To: <501508@nixpkgs.nixlore.dev>
References: <501508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501508/commits/4fc62969ea2708c6dfaa5e090922264d832c342f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bot-safe-agents/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bot-safe-agents/default.nix b/pkgs/development/python-modules/bot-safe-agents/default.nix
index cebc5690ae5f..9e8a8ff77cb3 100644
--- a/pkgs/development/python-modules/bot-safe-agents/default.nix
+++ b/pkgs/development/python-modules/bot-safe-agents/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "bot-safe-agents";
-  version = "1.1";
+  version = "1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ivan-sincek";
     repo = "bot-safe-agents";
     tag = "v${version}";
-    hash = "sha256-x+AoHg8JFq++qZIhxljIZp2pfxEd0jtETclttddN4sk=";
+    hash = "sha256-b4X3z8jX8kF3G1CEYxWl2jhWid3fRl7WfIMRfvAWlko=";
   };
 
   build-system = [ setuptools ];
