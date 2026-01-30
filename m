From: "TheK0tYaRa" <thek0tyara.alod123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Bump yt-dlp-ejs version to 0.4.0 for yt-dlp 2026.01.29
Date: Fri, 30 Jan 2026 00:17:45 +0000
Message-ID: <485183.patch.037d4e9984a2@nixpkgs.nixlore.dev>
In-Reply-To: <485183@nixpkgs.nixlore.dev>
References: <485183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485183/commits/037d4e9984a21079d46c7915168613a7440669f1
X-GitHub-Login: TheK0tYaRa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yt-dlp-ejs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yt-dlp-ejs/default.nix b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
index 156b6cd48f8b..ad015a8fbcf3 100644
--- a/pkgs/development/python-modules/yt-dlp-ejs/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "yt-dlp-ejs";
-  version = "0.3.2";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "ejs";
     tag = version;
-    hash = "sha256-o6qf4rfj42mCyvCBb+wyJmZKg3Q+ojsqbCcBfIJnTPg=";
+    hash = "sha256-/qq069SD7ESg+7pK4PC1EGLLI8zqjWUse7cArN4YuXE=";
   };
 
   pnpmDeps = fetchPnpmDeps {
