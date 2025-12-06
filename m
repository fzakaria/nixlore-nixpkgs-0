From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yt-dlp-ejs: 0.3.1 -> 0.3.2
Date: Sat, 06 Dec 2025 18:42:03 +0000
Message-ID: <468490.patch.5a2a3b42d674@nixpkgs.nixlore.dev>
In-Reply-To: <468490@nixpkgs.nixlore.dev>
References: <468490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468490/commits/5a2a3b42d674db759c3b17c9c4888d4aebca328d
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yt-dlp-ejs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/yt-dlp-ejs/default.nix b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
index 4faccb9358c6..98c54a6b1c8c 100644
--- a/pkgs/development/python-modules/yt-dlp-ejs/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "yt-dlp-ejs";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "ejs";
-    rev = "3e76dde15323725c7bb0e31ef78a8964156142ce";
-    hash = "sha256-lyQyZo9Hbb03Hp8A7e5emR7Yz5hic3UaOyYOXRCFcio=";
+    tag = version;
+    hash = "sha256-o6qf4rfj42mCyvCBb+wyJmZKg3Q+ojsqbCcBfIJnTPg=";
   };
 
   pnpmDeps = pnpm.fetchDeps {
