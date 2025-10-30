From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade-unstable: 3.2.8-unstable-2025-10-25 -> 3.2.8-unstable-2025-10-28
Date: Thu, 30 Oct 2025 00:59:51 +0000
Message-ID: <456862.patch.a984a02bdb9f@nixpkgs.nixlore.dev>
In-Reply-To: <456862@nixpkgs.nixlore.dev>
References: <456862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456862/commits/a984a02bdb9f62166b264a4ec1e768877555a31d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
index ed86e1b0feeb..ac98cf9049a1 100644
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.8-unstable-2025-10-25";
+  version = "3.2.8-unstable-2025-10-28";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "d473699512b6d41bc9e58c8e6df3b8f24156f3b4";
-    hash = "sha256-y5MB5BytWfcRe8orPwqZrObRKilCWz9eITxhQmgVmHc=";
+    rev = "3b82f41dea2bd67570af1479550653c20d192a6c";
+    hash = "sha256-utvsQVw20q1qkkOP11fBVo3IdMKijm8Ya5Ryr/BoNhU=";
   };
 
   nativeBuildInputs = [
