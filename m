From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.3-unstable-2025-11-01 -> 1.9.3-unstable-2025-11-05
Date: Mon, 10 Nov 2025 04:29:08 +0000
Message-ID: <460249.patch.26b071f0f44f@nixpkgs.nixlore.dev>
In-Reply-To: <460249@nixpkgs.nixlore.dev>
References: <460249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460249/commits/26b071f0f44fc06da6d903df22e5417d9deb6de0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 5091f2e8bdd3..5ef7341efa3d 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.3-unstable-2025-11-01";
+  version = "1.9.3-unstable-2025-11-05";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ranger";
     repo = "ranger";
-    rev = "6b646df44604fac6b7843119833a696789d6f3f3";
-    hash = "sha256-6zypE/i+lANPP8z7ILgPWgwCFXXhxi2s+RLgctsId5Q=";
+    rev = "f28690ef42778eb7982e2b309a2cc8d99f682eb4";
+    hash = "sha256-ZmUHHFth1jvMsyJ8XWRbLjoJnowRPZivFTim1VLh8hc=";
   };
 
   LC_ALL = "en_US.UTF-8";
