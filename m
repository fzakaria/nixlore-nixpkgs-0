From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solanum: 0-unstable-2025-09-20 -> 0-unstable-2025-10-13
Date: Wed, 15 Oct 2025 12:17:02 +0000
Message-ID: <452236.patch.5c72245524c3@nixpkgs.nixlore.dev>
In-Reply-To: <452236@nixpkgs.nixlore.dev>
References: <452236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452236/commits/5c72245524c349b8e0e9f226f9ef047cee7906e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solanum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index fb624bffbd3e..cb97b39c03d8 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "solanum";
-  version = "0-unstable-2025-09-20";
+  version = "0-unstable-2025-10-13";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
     repo = "solanum";
-    rev = "380dca67c2f270f1b60634b6ed9a90c80884684d";
-    hash = "sha256-R+TXRFzTVWxWVRSmPgmFjYplEonDKszsBckPWUS+gOU=";
+    rev = "2d483c6e3f0d33aef9447c17b3b55d3e86098831";
+    hash = "sha256-/84WXUqJTOMldIUJokPBNR4quU9YZM0PhWWWLAKoJsw=";
   };
 
   patches = [
