From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stayrtr: 0.6.2 -> 0.6.4
Date: Thu, 19 Mar 2026 13:40:28 +0000
Message-ID: <501309.patch.17022b416e1f@nixpkgs.nixlore.dev>
In-Reply-To: <501309@nixpkgs.nixlore.dev>
References: <501309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501309/commits/17022b416e1f86fb933db65f82e2e8f1a9a60a05
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stayrtr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stayrtr/package.nix b/pkgs/by-name/st/stayrtr/package.nix
index 5169a8f95f1b..a2c036b83587 100644
--- a/pkgs/by-name/st/stayrtr/package.nix
+++ b/pkgs/by-name/st/stayrtr/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "stayrtr";
-  version = "0.6.2";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "bgp";
     repo = "stayrtr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QdPp+AHOVn/L4lArhwUNNu3OP2ALEFzs/hVnfSxaEbg=";
+    hash = "sha256-7/n1rflDgJy2X/PTBTnxuxHMi1Kq/vwQQUepFb11EC0=";
   };
-  vendorHash = "sha256-m1CHpmTUQVkBjkjg2bjl9llU1Le1GLRKKLGT4h7MbnE=";
+  vendorHash = "sha256-ACfCBbW42tic/m86/pAUquqzK1k05VUtH61mRD4Hu+4=";
 
   ldflags = [
     "-s"
