From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mekuteriya: 0.1.5 -> 0.1.6
Date: Fri, 26 Dec 2025 07:46:43 +0000
Message-ID: <474266.patch.72c1e2fe17c0@nixpkgs.nixlore.dev>
In-Reply-To: <474266@nixpkgs.nixlore.dev>
References: <474266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474266/commits/72c1e2fe17c0f83ebcaccd405531421085ef1800
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mekuteriya/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mekuteriya/package.nix b/pkgs/by-name/me/mekuteriya/package.nix
index cd1a93fdd5b3..60b0030c7a2b 100644
--- a/pkgs/by-name/me/mekuteriya/package.nix
+++ b/pkgs/by-name/me/mekuteriya/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mekuteriya";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "frectonz";
     repo = "mek-ut-er-ya";
     rev = version;
-    hash = "sha256-bWp2UNrhCHY2DQWusGS9L9/jI2r23F34yLpuE6nuOD0=";
+    hash = "sha256-u3NK5KL3GjGekcFd4cB/z0omsL2FgiX8dMpcVl5h9s0=";
   };
 
-  cargoHash = "sha256-YIsM2IVtV1jG/JzCR9gQPqnKhtxJYdCWdTw4FlK3Y9w=";
+  cargoHash = "sha256-pmy0jXFA6qt8U69CQBmpVWYr+Ifn0Z+Dj0hRHxHPBoQ=";
 
   meta = {
     description = "Ethiopian Calendar CLI";
