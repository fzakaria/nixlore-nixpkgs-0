From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atheme: 7.2.12-unstable-2026-06-06 -> 7.2.12-unstable-2026-07-30
Date: Mon, 13 Jul 2026 07:27:12 +0000
Message-ID: <541339.patch.ccd1b5339705@nixpkgs.nixlore.dev>
In-Reply-To: <541339@nixpkgs.nixlore.dev>
References: <541339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541339/commits/ccd1b53397057fd393015d78283ea1a75e932505
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atheme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atheme/package.nix b/pkgs/by-name/at/atheme/package.nix
index 84072a66fe16..885b40f9423b 100644
--- a/pkgs/by-name/at/atheme/package.nix
+++ b/pkgs/by-name/at/atheme/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atheme";
-  version = "7.2.12-unstable-2026-06-06";
+  version = "7.2.12-unstable-2026-07-30";
 
   src = fetchFromGitHub {
     owner = "atheme";
     repo = "atheme";
-    rev = "b8b23c51cda120f2cfc5af9ac639cd257575f2ce";
-    hash = "sha256-+hOJH9tK78fNrxKyergHqMWaY0yBiFEWssS/r9IOQT0=";
+    rev = "bb8b8733b4ab04375b33269fab0d29677eed0922";
+    hash = "sha256-emjAsCPl+4/6JDwO4Cd1kDg9deaKonROQpeVHDVim8Y=";
     # for modules and pinned libmowgli
     fetchSubmodules = true;
     # configure checks for git tree
