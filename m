From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyfecvpn: 20230206.0 -> 20261202.0
Date: Wed, 02 Dec 2026 17:59:08 +0000
Message-ID: <596732.patch.01e8cfeca9a2@nixpkgs.nixlore.dev>
In-Reply-To: <596732@nixpkgs.nixlore.dev>
References: <596732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596732/commits/01e8cfeca9a2953e276a4a55b9674a5ee3911aa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyfecvpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinyfecvpn/package.nix b/pkgs/by-name/ti/tinyfecvpn/package.nix
index 650ccff79349..678d933da595 100644
--- a/pkgs/by-name/ti/tinyfecvpn/package.nix
+++ b/pkgs/by-name/ti/tinyfecvpn/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyfecvpn";
-  version = "20230206.0";
+  version = "20261202.0";
 
   src = fetchFromGitHub {
     owner = "wangyu-";
     repo = "tinyfecvpn";
     tag = finalAttrs.version;
-    hash = "sha256-g4dduREH64TDK3Y2PKc5RZiISW4h2ALRh8vQK7jvCZU=";
+    hash = "sha256-PnwIpXIyFUabmjDPGarcmUanEZEHVeJvRdLfR5BDoLQ=";
     fetchSubmodules = true;
   };
 
