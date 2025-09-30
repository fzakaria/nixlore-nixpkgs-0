From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hpipm: 0.1.3-unstable-2025-09-25 -> 0.1.3-unstable-2025-07-25
Date: Tue, 30 Sep 2025 17:16:53 +0000
Message-ID: <447543.patch.dd4e5b4a6510@nixpkgs.nixlore.dev>
In-Reply-To: <447543@nixpkgs.nixlore.dev>
References: <447543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447543/commits/dd4e5b4a6510c977b0383b9c30cb35c5fe8c5dfd
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back in time to unbreak casadi.
I must have failed something while retesting after https://github.com/NixOS/nixpkgs/pull/444660#discussion_r2379636210
---
 pkgs/by-name/hp/hpipm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hp/hpipm/package.nix b/pkgs/by-name/hp/hpipm/package.nix
index ad220cdb2b50..d818a4c05140 100644
--- a/pkgs/by-name/hp/hpipm/package.nix
+++ b/pkgs/by-name/hp/hpipm/package.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "hpipm";
   #version = "0.1.3";  not building, use master instead
-  version = "0.1.3-unstable-2025-09-25";
+  version = "0.1.3-unstable-2025-07-25";
 
   src = fetchFromGitHub {
     owner = "giaf";
     repo = "hpipm";
-    rev = "8f3a2d00f6d1bd7101fb651391fba79377915288";
-    hash = "sha256-XtnUs1RiB7zJOv7zdRzB31hnxDYaiH+Q4SLyE6/kuEg=";
+    rev = "00c2a084e059e2e1b79877f668e282d0c4282110";
+    hash = "sha256-Lg7po7xTs9jc8FiYFMbNFJooTjOpzBFiyd5f+TPMWQA=";
   };
 
   nativeBuildInputs = [ cmake ];
