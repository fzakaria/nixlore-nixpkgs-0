From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ixwebsocket: 12.0.1 -> 12.1.0
Date: Wed, 18 Nov 2026 16:54:46 +0000
Message-ID: <589995.patch.8b3b9c2ee3ef@nixpkgs.nixlore.dev>
In-Reply-To: <589995@nixpkgs.nixlore.dev>
References: <589995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589995/commits/8b3b9c2ee3effbb5b209587f560057bcbbd2e0d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ix/ixwebsocket/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ix/ixwebsocket/package.nix b/pkgs/by-name/ix/ixwebsocket/package.nix
index a7f0ce6f2a3e..af9325873dd7 100644
--- a/pkgs/by-name/ix/ixwebsocket/package.nix
+++ b/pkgs/by-name/ix/ixwebsocket/package.nix
@@ -9,12 +9,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ixwebsocket";
-  version = "12.0.1";
+  version = "12.1.0";
   src = fetchFromGitHub {
     owner = "machinezone";
     repo = "IXWebSocket";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2QWIpLVIs2vGuMEhewDyihYdDQBz7SsOtfZ6pE67j2Q=";
+    hash = "sha256-nw8BhVzO4eNrTUals9GMY33BDzfgt0yPOGT+n+X1gRY=";
   };
 
   cmakeFlags = [
