From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mympd: 26.1.0 -> 26.1.1
Date: Fri, 23 Oct 2026 09:22:07 +0000
Message-ID: <577725.patch.f494a1a7f3b8@nixpkgs.nixlore.dev>
In-Reply-To: <577725@nixpkgs.nixlore.dev>
References: <577725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577725/commits/f494a1a7f3b874101f51dde755d69e6ac596f892
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mympd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mympd/package.nix b/pkgs/by-name/my/mympd/package.nix
index 29cb5acdea46..760c3ec55ae0 100644
--- a/pkgs/by-name/my/mympd/package.nix
+++ b/pkgs/by-name/my/mympd/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mympd";
-  version = "26.1.0";
+  version = "26.1.1";
 
   src = fetchFromGitHub {
     owner = "jcorporation";
     repo = "myMPD";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-r1TFf5dvuiFbItx+TXc070PnXHi78/fIx9CNC/mheTc=";
+    sha256 = "sha256-WcBzUj9q+0wC4rXd/qP61sc2eQ2hSHOWh/KTCl1Nd5U=";
   };
 
   nativeBuildInputs = [
