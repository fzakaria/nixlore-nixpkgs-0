From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparse: 0.6.4-unstable-2024-02-03 -> 0.6.5-rc1-unstable-2025-12-18
Date: Wed, 30 Sep 2026 12:01:30 +0000
Message-ID: <568612.patch.60f013c94ba2@nixpkgs.nixlore.dev>
In-Reply-To: <568612@nixpkgs.nixlore.dev>
References: <568612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568612/commits/60f013c94ba22ced1f6c7222451805dde80732c6
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/sparse/package.nix b/pkgs/by-name/sp/sparse/package.nix
index 38200f5c4330..a9a45a26ba47 100644
--- a/pkgs/by-name/sp/sparse/package.nix
+++ b/pkgs/by-name/sp/sparse/package.nix
@@ -16,12 +16,12 @@ let
 in
 stdenv.mkDerivation {
   pname = "sparse";
-  version = "0.6.4-unstable-2024-02-03";
+  version = "0.6.5-rc1-unstable-2025-12-18";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/devel/sparse/sparse.git";
-    rev = "0196afe16a50c76302921b139d412e82e5be2349";
-    hash = "sha256-Fft3hm988Xw92WIwXEoVoX7xzzkDhKy+bn9YuQIOhSk=";
+    rev = "37156835e3d725b6d750f000be33ba3814bb2310";
+    hash = "sha256-662n1ENn8ZsiBtSBx6Vr1MrRAwzvob0Y1ifnBVtfB5k=";
   };
 
   preConfigure = ''
