From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] qcard: 0.7.1 -> 0.7.2
Date: Fri, 03 Oct 2025 07:58:16 +0000
Message-ID: <448168.patch.a6deff0010ed@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/a6deff0010edd4eacd18ff57d94da4b222e89239
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qc/qcard/package.nix b/pkgs/by-name/qc/qcard/package.nix
index 2b16fc335a70..14445cc30fd9 100644
--- a/pkgs/by-name/qc/qcard/package.nix
+++ b/pkgs/by-name/qc/qcard/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "qcard";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromSourcehut {
     owner = "~psic4t";
     repo = "qcard";
     rev = version;
-    hash = "sha256-OwmJSeAOZTX7jMhoLHSIJa0jR8zCadISQF/PqFqltRY=";
+    hash = "sha256-9LLinUIPzvNItzz4LZpUg0zIwzwtDC9k19BQb7Ers5Q=";
   };
 
   vendorHash = null;
