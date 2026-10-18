From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lichess-bot: 2026.8.9.2 -> 2026.11.22.1
Date: Sun, 18 Oct 2026 19:30:31 +0000
Message-ID: <575725.patch.2d20ed5bb9bd@nixpkgs.nixlore.dev>
In-Reply-To: <575725@nixpkgs.nixlore.dev>
References: <575725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575725/commits/2d20ed5bb9bd23a67319d15a1cde43f432dc12d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-bot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index 6534a99cfc44..0e5aac2f55ed 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "lichess-bot";
-  version = "2026.8.9.2";
+  version = "2026.11.22.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "lichess-bot-devs";
     repo = "lichess-bot";
-    rev = "df7e730de58cc3ef2f1415a0dc2eeda842d39167";
-    hash = "sha256-nMG94EZMvLOA1ob0RRNCaE0Ks4d4l9O4aHO1ZYM0q5E=";
+    rev = "a31b965a8eda79f3a8ec76b49ef9349fbf6c63bd";
+    hash = "sha256-GZVAoRYohWZq/W7vciUOxMNq62UgDOGvLfIIKPTyu+U=";
   };
 
   propagatedBuildInputs = with python3Packages; [
