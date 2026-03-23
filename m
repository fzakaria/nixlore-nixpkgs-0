From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpegli: 0-unstable-2025-02-11 -> 0-unstable-2026-03-20
Date: Mon, 23 Mar 2026 07:10:20 +0000
Message-ID: <502446.patch.919a9d4f10d2@nixpkgs.nixlore.dev>
In-Reply-To: <502446@nixpkgs.nixlore.dev>
References: <502446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502446/commits/919a9d4f10d250a71ba6b1dc28c5a4442dbc7c55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpegli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jp/jpegli/package.nix b/pkgs/by-name/jp/jpegli/package.nix
index 65095bff49c0..52c8bb62f7d9 100644
--- a/pkgs/by-name/jp/jpegli/package.nix
+++ b/pkgs/by-name/jp/jpegli/package.nix
@@ -19,13 +19,13 @@
 }:
 stdenv.mkDerivation {
   pname = "jpegli";
-  version = "0-unstable-2025-02-11";
+  version = "0-unstable-2026-03-20";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "jpegli";
-    rev = "bc19ca2393f79bfe0a4a9518f77e4ad33ce1ab7a";
-    hash = "sha256-8th+QHLOoAIbSJwFyaBxUXoCXwj7K7rgg/cCK7LgOb0=";
+    rev = "a069db9215c9aab9f3a685d012b55f1c3a85c164";
+    hash = "sha256-YTp69ycZLdZPMZlCsqbmBcao+SX4RW+mY5lOvbogPHA=";
     fetchSubmodules = true;
   };
 
