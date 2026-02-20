From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade-unstable: 3.2.11-unstable-2026-02-10 -> 3.2.11-unstable-2026-02-18
Date: Fri, 20 Feb 2026 02:10:50 +0000
Message-ID: <492332.patch.104ee1941804@nixpkgs.nixlore.dev>
In-Reply-To: <492332@nixpkgs.nixlore.dev>
References: <492332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492332/commits/104ee1941804f26c617f66af435a0db0347cf847
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
index ce544a69a413..14eebfe9310e 100644
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.11-unstable-2026-02-10";
+  version = "3.2.11-unstable-2026-02-18";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "b2c302bb9723a7ef12315c299244874249f4f13b";
-    hash = "sha256-lUyDsJb2DXCSwRp7G9YF9aAWhJ7a2mXriTPmQ2/nhaQ=";
+    rev = "3615810ce2aee36909fb0a1a1e8a605edc2caf81";
+    hash = "sha256-/70LynJvcrjM4ztudaPp2pv6hPy+TQXwafwLj0n7T8E=";
   };
 
   nativeBuildInputs = [
