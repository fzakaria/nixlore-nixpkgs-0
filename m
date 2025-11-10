From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] last: 1648 -> 1651
Date: Mon, 10 Nov 2025 14:05:10 +0000
Message-ID: <460353.patch.763baff5acc8@nixpkgs.nixlore.dev>
In-Reply-To: <460353@nixpkgs.nixlore.dev>
References: <460353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460353/commits/763baff5acc8f4074b84351c5dfabf894c6000a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/last/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/last/package.nix b/pkgs/by-name/la/last/package.nix
index a582d8fd6c1d..e3c044822221 100644
--- a/pkgs/by-name/la/last/package.nix
+++ b/pkgs/by-name/la/last/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "last";
-  version = "1648";
+  version = "1651";
 
   src = fetchFromGitLab {
     owner = "mcfrith";
     repo = "last";
     tag = version;
-    hash = "sha256-U1FGP6jzB36HLwTFKm/VMZWPPjo6mVuV/ePhGIkQgpg=";
+    hash = "sha256-TAc9prYydX5XO31f6p5DD7XMxVbNOW9ROtB7Agd7t8c=";
   };
 
   nativeBuildInputs = [
