From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2025-10-03 -> 0-unstable-2025-10-15
Date: Thu, 16 Oct 2025 11:33:21 +0000
Message-ID: <452560.patch.9edb8c015ac3@nixpkgs.nixlore.dev>
In-Reply-To: <452560@nixpkgs.nixlore.dev>
References: <452560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452560/commits/9edb8c015ac3276f9a58c9c0a901cfa89da3e51e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index 9d06c8e20d7d..bc12cbaf6c8d 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "nu_scripts";
-  version = "0-unstable-2025-10-03";
+  version = "0-unstable-2025-10-15";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nu_scripts";
-    rev = "0fae4807a6216549a5a7973085b3bd4530e86dbc";
-    hash = "sha256-7gQocXY0B7dJjo4R6fPrdPIYU051hrtNp1Y4s1tPUt8=";
+    rev = "0b97c5e1444b13db7c263bee646dea1e1ffe4ddb";
+    hash = "sha256-tKMLaSNniylbo9f0wdUzUZm059RPqyFQlxMtiTPIkWQ=";
   };
 
   installPhase = ''
