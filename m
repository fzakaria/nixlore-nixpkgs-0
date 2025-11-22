From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmat-oss: 1.10.0 -> 1.11.1
Date: Sat, 22 Nov 2025 03:30:38 +0000
Message-ID: <463917.patch.62424faa0d7f@nixpkgs.nixlore.dev>
In-Reply-To: <463917@nixpkgs.nixlore.dev>
References: <463917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463917/commits/62424faa0d7f6153dc85fcd48ac22b9617de182b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmat-oss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hm/hmat-oss/package.nix b/pkgs/by-name/hm/hmat-oss/package.nix
index bc5974ee8a89..5825d5ae0d8c 100644
--- a/pkgs/by-name/hm/hmat-oss/package.nix
+++ b/pkgs/by-name/hm/hmat-oss/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hmat-oss";
-  version = "1.10.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "jeromerobert";
     repo = "hmat-oss";
     tag = finalAttrs.version;
-    hash = "sha256-GnFlvZCEzSCcBVLjFWLe+AKXVA6UMs/gycrOJ2TBqrE=";
+    hash = "sha256-IuCL6d6oAOGnFKKXsqtNaWYVxUKZ1jTDvkA8cIkuU74=";
   };
 
   cmakeFlags = [
