From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circle-flags: 2.7.0 -> 2.8.0
Date: Thu, 18 Dec 2025 04:54:45 +0000
Message-ID: <471883.patch.aeb854934c2a@nixpkgs.nixlore.dev>
In-Reply-To: <471883@nixpkgs.nixlore.dev>
References: <471883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471883/commits/aeb854934c2aaf5b2512d1df5a949683790d077b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circle-flags/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circle-flags/package.nix b/pkgs/by-name/ci/circle-flags/package.nix
index 97411b6e3a01..12f560897a86 100644
--- a/pkgs/by-name/ci/circle-flags/package.nix
+++ b/pkgs/by-name/ci/circle-flags/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "circle-flags";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "HatScripts";
     repo = "circle-flags";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/+f5MDRW+tRH+jMtl3XuVPBShgy2PlD3NY+74mJa2Qk=";
+    hash = "sha256-Wa59G8ov/S89BABtpey/ueplztiYIUXrSDg72wG74jQ=";
   };
 
   installPhase = ''
