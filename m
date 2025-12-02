From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2025-11-25 -> 11.7-unstable-2025-12-02
Date: Tue, 02 Dec 2025 15:49:41 +0000
Message-ID: <467177.patch.a0ae17f9739b@nixpkgs.nixlore.dev>
In-Reply-To: <467177@nixpkgs.nixlore.dev>
References: <467177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467177/commits/a0ae17f9739b9e55cb4b3ed08353c88668ac3ecf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index f60eedfb8873..99109352a206 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2025-11-25";
+  version = "11.7-unstable-2025-12-02";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "eb523a95c050ccabb912dc1e5fad1ba32ea4c9d8";
-    hash = "sha256-Gkn+kUiwq3yn7qJwFAiJKl/u/4gGTMuDo7tQEXSY+Lo=";
+    rev = "d039a7b54db491a701c0a737269ed944eb0e90d2";
+    hash = "sha256-gV1hnZe4E8pTxn3w7c/m1aHF3Cwuod0wJED4MPvFxkI=";
   };
 
   buildInputs =
