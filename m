From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circle-flags: 2.8.0 -> 2.9.0
Date: Fri, 11 Dec 2026 11:32:01 +0000
Message-ID: <600741.patch.901659a3db05@nixpkgs.nixlore.dev>
In-Reply-To: <600741@nixpkgs.nixlore.dev>
References: <600741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600741/commits/901659a3db05d037c7f01ed24867771df4243d61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circle-flags/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circle-flags/package.nix b/pkgs/by-name/ci/circle-flags/package.nix
index 12f560897a86..74e1cbc246fe 100644
--- a/pkgs/by-name/ci/circle-flags/package.nix
+++ b/pkgs/by-name/ci/circle-flags/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "circle-flags";
-  version = "2.8.0";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "HatScripts";
     repo = "circle-flags";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Wa59G8ov/S89BABtpey/ueplztiYIUXrSDg72wG74jQ=";
+    hash = "sha256-UQuYLuk7CIKByMfWAfpqfgK/7DQ0/gbhopQKNDWwUKE=";
   };
 
   installPhase = ''
