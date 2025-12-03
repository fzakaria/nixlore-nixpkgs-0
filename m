From: =?utf-8?q?Juan_Pedro_Bol=C3=ADvar_Puente?= <raskolnikov@gnu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dracula-icon-theme: 0-unstable-2024-05-26 -> 0-unstable-2025-08-2
Date: Wed, 03 Dec 2025 10:19:21 +0000
Message-ID: <467430.patch.a81273828ce3@nixpkgs.nixlore.dev>
In-Reply-To: <467430@nixpkgs.nixlore.dev>
References: <467430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467430/commits/a81273828ce3ceac92f6811fa15e5b8562394675
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dracula-icon-theme/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dr/dracula-icon-theme/package.nix b/pkgs/by-name/dr/dracula-icon-theme/package.nix
index 92441b185ed4..f82e4fa531ce 100644
--- a/pkgs/by-name/dr/dracula-icon-theme/package.nix
+++ b/pkgs/by-name/dr/dracula-icon-theme/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "dracula-icon-theme";
-  version = "0-unstable-2024-05-26";
+  version = "0-unstable-2025-08-2";
 
   src = fetchFromGitHub {
-    owner = "m4thewz";
-    repo = "dracula-icons";
-    rev = "6232e5217429a3ae6396c9e054f5338cecdbb7a5";
-    hash = "sha256-u2cIUTLWYs8VIqg6ZAUyz0nmzuFAZC4oh7bE67+B1Vg=";
+    owner  = "m4thewz";
+    repo   = "dracula-icons";
+    rev    = "de2a8edd94608ba0ac4dcf5a187af0ffaa511ebc";
+    sha256 = "sha256-JUjC6oalD7teSzzdMqLTXn7eJTZQbPP/oDeLBC7bG6E=";
   };
 
   nativeBuildInputs = [
