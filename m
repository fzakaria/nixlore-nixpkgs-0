From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows.mcfgthreads: 2.5.1 -> 2.5.2
Date: Sun, 29 Nov 2026 19:54:11 +0000
Message-ID: <595193.patch.87f37593e316@nixpkgs.nixlore.dev>
In-Reply-To: <595193@nixpkgs.nixlore.dev>
References: <595193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595193/commits/87f37593e316737dcb19293b1762ff422e5f2f5e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/mcfgthreads/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/windows/mcfgthreads/default.nix b/pkgs/os-specific/windows/mcfgthreads/default.nix
index 26d061abadfb..f185b0d9211a 100644
--- a/pkgs/os-specific/windows/mcfgthreads/default.nix
+++ b/pkgs/os-specific/windows/mcfgthreads/default.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mcfgthread";
-  version = "2.5.1";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "lhmouse";
     repo = "mcfgthread";
     tag = "v${lib.versions.majorMinor finalAttrs.version}-ga.${lib.versions.patch finalAttrs.version}";
-    hash = "sha256-vQiNWMWpxrun32gyw90jGsWLFQ13f05RpNvX0FbUSug=";
+    hash = "sha256-O8bgRT1qx3h57cMd28LkfW/qbKA9tUirER/963Su1NU=";
   };
 
   postPatch = ''
