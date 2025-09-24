From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bot-safe-agents: 1.0 -> 1.1
Date: Wed, 24 Sep 2025 17:20:52 +0000
Message-ID: <445843.patch.f17d5716b6d1@nixpkgs.nixlore.dev>
In-Reply-To: <445843@nixpkgs.nixlore.dev>
References: <445843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445843/commits/f17d5716b6d102dbeae1f7a24399dd7c47e913ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bot-safe-agents/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bot-safe-agents/default.nix b/pkgs/development/python-modules/bot-safe-agents/default.nix
index d50ebd986727..d254f93e06a1 100644
--- a/pkgs/development/python-modules/bot-safe-agents/default.nix
+++ b/pkgs/development/python-modules/bot-safe-agents/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "bot-safe-agents";
-  version = "1.0";
+  version = "1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ivan-sincek";
     repo = "bot-safe-agents";
     tag = "v${version}";
-    hash = "sha256-XO7iCZ7Dik7CmeFPwmMZf5K4COT5mRhDZMTsQxfR45c=";
+    hash = "sha256-x+AoHg8JFq++qZIhxljIZp2pfxEd0jtETclttddN4sk=";
   };
 
   build-system = [ setuptools ];
