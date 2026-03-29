From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microhs: 0.15.3.0 -> 0.15.4.0
Date: Sun, 29 Mar 2026 01:22:26 +0000
Message-ID: <504561.patch.e182a51191dd@nixpkgs.nixlore.dev>
In-Reply-To: <504561@nixpkgs.nixlore.dev>
References: <504561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504561/commits/e182a51191dd2b9166aa3bb91c83b38038da2250
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microhs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microhs/package.nix b/pkgs/by-name/mi/microhs/package.nix
index fe115366c11f..847f3c766f66 100644
--- a/pkgs/by-name/mi/microhs/package.nix
+++ b/pkgs/by-name/mi/microhs/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "microhs";
-  version = "0.15.3.0";
+  version = "0.15.4.0";
 
   src = fetchFromGitHub {
     owner = "augustss";
     repo = "MicroHs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JuqdArVzziJC4/QZLfPguXbd+ZiPD3bgf1mGYghkxy0=";
+    hash = "sha256-V3Of72rpXvImV90sSoYz02H06o1J3FqHDQNbB+M6/8A=";
   };
 
   # mcabal doesn't seem to respect the make flag and fails with /homeless-shelter
