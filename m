From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2025-12-12 -> 11.7-unstable-2025-12-19
Date: Mon, 22 Dec 2025 10:46:35 +0000
Message-ID: <473245.patch.f37523a63e04@nixpkgs.nixlore.dev>
In-Reply-To: <473245@nixpkgs.nixlore.dev>
References: <473245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473245/commits/f37523a63e04d5fdef2743c5605be6212beb5887
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 95494ac5e6fb..2e420a04a186 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2025-12-12";
+  version = "11.7-unstable-2025-12-19";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "0aae934b91975b85eba6de9fb041ec85e55efc8f";
-    hash = "sha256-gjmeP9qKEMrz7dWH5SoLldwZ7wrFswd8gLIN+ae7y5E=";
+    rev = "7fb6a59b5150e6146c6d3df3bb9e9cba7ae449bc";
+    hash = "sha256-nZMvdlaVyI2zH0r8yrZn1ESN+7/Wk2D+OWujzPahnZU=";
   };
 
   buildInputs =
