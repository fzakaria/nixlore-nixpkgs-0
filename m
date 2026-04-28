From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamenetworkingsockets: 1.4.1 -> 1.6.1
Date: Tue, 28 Apr 2026 20:42:26 +0000
Message-ID: <514541.patch.0167314faf7b@nixpkgs.nixlore.dev>
In-Reply-To: <514541@nixpkgs.nixlore.dev>
References: <514541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514541/commits/0167314faf7b9f2aa773af554a258c2f62a7daeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamenetworkingsockets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamenetworkingsockets/package.nix b/pkgs/by-name/ga/gamenetworkingsockets/package.nix
index bee7a9895761..2f036ecfbbb4 100644
--- a/pkgs/by-name/ga/gamenetworkingsockets/package.nix
+++ b/pkgs/by-name/ga/gamenetworkingsockets/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "GameNetworkingSockets";
-  version = "1.4.1";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
     repo = "GameNetworkingSockets";
     rev = "v${finalAttrs.version}";
-    sha256 = "12741wmpvy7mcvqqmjg4a7ph75rwliwgclhk4imjijqf2qkvsphd";
+    sha256 = "sha256-hklwCdLVtqOfxPPjftzd8c0oZCQSnb2Dp6qXL9OtgSY=";
   };
 
   nativeBuildInputs = [
