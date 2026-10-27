From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxp: 1.74.0 -> 1.76.0
Date: Tue, 27 Oct 2026 10:46:43 +0000
Message-ID: <579620.patch.ebc2604b21b7@nixpkgs.nixlore.dev>
In-Reply-To: <579620@nixpkgs.nixlore.dev>
References: <579620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579620/commits/ebc2604b21b7e687f4094f29ce3707d0bc514b9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxp/package.nix b/pkgs/by-name/tm/tmuxp/package.nix
index 69d7db59c6dc..47c3a4fb8261 100644
--- a/pkgs/by-name/tm/tmuxp/package.nix
+++ b/pkgs/by-name/tm/tmuxp/package.nix
@@ -7,12 +7,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tmuxp";
-  version = "1.74.0";
+  version = "1.76.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-ngSA6gEpmWAmNYh+BGHTlcLYqm42qFtabR1l3NbHgJw=";
+    hash = "sha256-rtrTKcWTTpOA7s9D5Kk3L0+HyrZAyWlRBeHpHJ2uyW8=";
   };
 
   build-system = with python3Packages; [
