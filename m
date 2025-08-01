From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gnomeExtensions.argos:_unstable-2024-10-28_?= =?utf-8?q?=E2=86=92_unstable-2025-03-27?=
Date: Fri, 01 Aug 2025 07:45:58 +0000
Message-ID: <430049.patch.a7f31b68ca97@nixpkgs.nixlore.dev>
In-Reply-To: <430049@nixpkgs.nixlore.dev>
References: <430049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430049/commits/a7f31b68ca972ce5ed972a5ccf7e733e59b9bf4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit cf76ec93df21f5c847965148670ba3a7bec31038)
---
 pkgs/desktops/gnome/extensions/argos/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/argos/default.nix b/pkgs/desktops/gnome/extensions/argos/default.nix
index 5e845e1741c9..250838d7edf8 100644
--- a/pkgs/desktops/gnome/extensions/argos/default.nix
+++ b/pkgs/desktops/gnome/extensions/argos/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "argos";
-  version = "unstable-2024-10-28";
+  version = "unstable-2025-03-27";
 
   src = fetchFromGitHub {
     owner = "p-e-w";
     repo = "argos";
-    rev = "cd0de7c79072979bed41e0ad75741bbd8e113950";
-    hash = "sha256-rNS2rvHZOpl9mSoERfsX6UfEaAb6lWTI9y6HXKrl81E=";
+    rev = "13264042ae8b8a6f9f4778c623780e38e5d1cd89";
+    hash = "sha256-PMMpTaihMHj1FmnjJoZqAhDYVd263M1OZAC+OAnaZEg=";
   };
 
   installPhase = ''
