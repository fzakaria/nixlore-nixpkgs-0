From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdgenie: 0.99.0-unstable-2026-11-05 -> 0.99.0-unstable-2026-11-24
Date: Thu, 26 Nov 2026 17:23:03 +0000
Message-ID: <593730.patch.ff23f7525c11@nixpkgs.nixlore.dev>
In-Reply-To: <593730@nixpkgs.nixlore.dev>
References: <593730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593730/commits/ff23f7525c1128d70764675e70a5c5d4922063c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemdgenie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemdgenie/package.nix b/pkgs/by-name/sy/systemdgenie/package.nix
index 0d198f34b51f..cc094c4c0af7 100644
--- a/pkgs/by-name/sy/systemdgenie/package.nix
+++ b/pkgs/by-name/sy/systemdgenie/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "systemdgenie";
-  version = "0.99.0-unstable-2026-11-05";
+  version = "0.99.0-unstable-2026-11-24";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "SystemdGenie";
     owner = "system";
-    rev = "000d19ed126881c9d853062bf8d7f18d14efed2c";
-    hash = "sha256-7Uf3zvlXn3IkQTMsV/aVSM9NCP/W4zMDQUmeYBrdJr8=";
+    rev = "4d21b143726e5463a488adf9df6b2cfa4d775f26";
+    hash = "sha256-mcfnNTWxa5Bvxwrfpcb+PVSO6BDzup3JIiAxYS+gg/w=";
   };
 
   strictDeps = true;
