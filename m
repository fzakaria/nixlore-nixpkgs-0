From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-lfs-transfer: 0.1.0-unstable-2024-10-07 -> 0.1.0-unstable-2026-08-12
Date: Thu, 22 Oct 2026 09:57:44 +0000
Message-ID: <577265.patch.fd27d2d88e9d@nixpkgs.nixlore.dev>
In-Reply-To: <577265@nixpkgs.nixlore.dev>
References: <577265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577265/commits/fd27d2d88e9d2e44aa3b7e9856a705418bb45272
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-lfs-transfer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-lfs-transfer/package.nix b/pkgs/by-name/gi/git-lfs-transfer/package.nix
index b7966fb75833..36938ccd5ef6 100644
--- a/pkgs/by-name/gi/git-lfs-transfer/package.nix
+++ b/pkgs/by-name/gi/git-lfs-transfer/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule {
   pname = "git-lfs-transfer";
-  version = "0.1.0-unstable-2024-10-07";
+  version = "0.1.0-unstable-2026-08-12";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "git-lfs-transfer";
-    rev = "422d24414fe4b803849b3f6fe7c4d8ab1b40803b";
-    hash = "sha256-YsplPW3i4W1RfkWQI1eGXFXb3JofQwKe+9LbjxeL1cM=";
+    rev = "971c0284dc33b1ed3f7ed9dde5d4fc0cee62db6b";
+    hash = "sha256-RBkz9JdxQ93pfge/9gWniin3PRuajHnOK864v1wedBM=";
   };
 
-  vendorHash = "sha256-1cGlhLdnU6yTqzcB3J1cq3gawncbtdgkb3LFh2ZmXbM=";
+  vendorHash = "sha256-JoRI7kQWZZ3gJDm1eVYKhe0SKoBMcx5lGymeYAc243g=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
