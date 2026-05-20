From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lichess-bot: 2026.5.12.2 -> 2026.8.2.1
Date: Wed, 20 May 2026 19:17:59 +0000
Message-ID: <522344.patch.a3b4837615e7@nixpkgs.nixlore.dev>
In-Reply-To: <522344@nixpkgs.nixlore.dev>
References: <522344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522344/commits/a3b4837615e784f81a63d48b476ce9dfcfa91d7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-bot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index 5d87e89f1734..cf2e215040aa 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "lichess-bot";
-  version = "2026.5.12.2";
+  version = "2026.8.2.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "lichess-bot-devs";
     repo = "lichess-bot";
-    rev = "c67bbfe57e0d406fd774958bd571f82f0ae5580a";
-    hash = "sha256-oIw6UmKOP6Ut+CtvdPXPF6LrHyQQndEN0YlWvJ/hZ/I=";
+    rev = "bedd1d9e86a8c4c96319490533e4e20fe63d1ac8";
+    hash = "sha256-GT10vETgXYoQdqaofxx0AFbRNgJAVNpvZd0R+oACUTE=";
   };
 
   propagatedBuildInputs = with python3Packages; [
