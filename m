From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daktari: 0.0.360 -> 0.0.365
Date: Fri, 06 Nov 2026 22:17:15 +0000
Message-ID: <584179.patch.e268c085b305@nixpkgs.nixlore.dev>
In-Reply-To: <584179@nixpkgs.nixlore.dev>
References: <584179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584179/commits/e268c085b305aa91b3ca715505a91abcdc8b973c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daktari/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daktari/package.nix b/pkgs/by-name/da/daktari/package.nix
index 433bd6165fed..afb99240fb35 100644
--- a/pkgs/by-name/da/daktari/package.nix
+++ b/pkgs/by-name/da/daktari/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "daktari";
-  version = "0.0.360";
+  version = "0.0.365";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "genio-learn";
     repo = "daktari";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-edzX0cOnfPNdhwgBHYvGHKdfp3hGhvM3PlZQEOf9gKI=";
+    hash = "sha256-AALQte0TfNLTWI55/nLHi4CbB6ttyd4vJSTHdNSLQ7Y=";
   };
 
   patches = [ ./optional-pyclip.patch ];
