From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-procps: 0.0.1-unstable-2026-09-06 -> 0.0.1-unstable-2026-09-18
Date: Sat, 19 Sep 2026 13:49:11 +0000
Message-ID: <564932.patch.28b2455cd6c0@nixpkgs.nixlore.dev>
In-Reply-To: <564932@nixpkgs.nixlore.dev>
References: <564932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564932/commits/28b2455cd6c07c322dbdefc21a691be178b2be24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-procps/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-procps/package.nix b/pkgs/by-name/uu/uutils-procps/package.nix
index c19ce3bac96e..8130bec53155 100644
--- a/pkgs/by-name/uu/uutils-procps/package.nix
+++ b/pkgs/by-name/uu/uutils-procps/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-procps";
-  version = "0.0.1-unstable-2026-09-06";
+  version = "0.0.1-unstable-2026-09-18";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "procps";
-    rev = "ec4b560ff4646a93a174ee272d405fbbc0e6d081";
-    hash = "sha256-C/fmxfMpM/Pq9p1KxUKfjLRHFZGY27stfNolE6aiQ7I=";
+    rev = "dcec30bf9d9b83f993968db82a6ebf03aa8fc2fe";
+    hash = "sha256-8kq+yLYHatsyTCqsL+iYH2GYu2v9N8f5CwrGND15PY0=";
   };
 
-  cargoHash = "sha256-vRo6y3r9q2AUte3uE0WWI9mJ7sUdcrxNYiMLBvPSlb8=";
+  cargoHash = "sha256-Ykq6+hAT2960k3FTxgGmJxl0+K9uroinrwgV4mzo9hc=";
 
   cargoBuildFlags = [ "--workspace" ];
 
