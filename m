From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ixwebsocket: 12.1.0 -> 13.0.0
Date: Mon, 30 Nov 2026 00:18:23 +0000
Message-ID: <595311.patch.caae970a26b2@nixpkgs.nixlore.dev>
In-Reply-To: <595311@nixpkgs.nixlore.dev>
References: <595311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595311/commits/caae970a26b2b02b0eac70a1e6a93e625cb3c148
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ix/ixwebsocket/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ix/ixwebsocket/package.nix b/pkgs/by-name/ix/ixwebsocket/package.nix
index af9325873dd7..21020821e69b 100644
--- a/pkgs/by-name/ix/ixwebsocket/package.nix
+++ b/pkgs/by-name/ix/ixwebsocket/package.nix
@@ -9,12 +9,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ixwebsocket";
-  version = "12.1.0";
+  version = "13.0.0";
   src = fetchFromGitHub {
     owner = "machinezone";
     repo = "IXWebSocket";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nw8BhVzO4eNrTUals9GMY33BDzfgt0yPOGT+n+X1gRY=";
+    hash = "sha256-+eEpIjoEPFejtyeo2q03AR8EmKCggP8I2hoWOLEJikA=";
   };
 
   cmakeFlags = [
