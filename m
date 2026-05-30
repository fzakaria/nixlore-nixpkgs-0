From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosage: 3.2 -> 3.3
Date: Sat, 30 May 2026 12:17:59 +0000
Message-ID: <525932.patch.68f205e5ce58@nixpkgs.nixlore.dev>
In-Reply-To: <525932@nixpkgs.nixlore.dev>
References: <525932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525932/commits/68f205e5ce580485102f3f341274880ed8e43038
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dosage/package.nix b/pkgs/by-name/do/dosage/package.nix
index ba8df5ec66a9..ffeebba41ab5 100644
--- a/pkgs/by-name/do/dosage/package.nix
+++ b/pkgs/by-name/do/dosage/package.nix
@@ -7,11 +7,11 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dosage";
-  version = "3.2";
+  version = "3.3";
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    sha256 = "sha256-MHikoqbsQ2WkDi+S+1fhHuJy/cwzHu6PVy/JfALNJUI=";
+    sha256 = "sha256-hkk8JCR1cWrYJFOlSfZkGtSHvPQcQ9O+0MMLfq9x0us=";
   };
 
   pyproject = true;
