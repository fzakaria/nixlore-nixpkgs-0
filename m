From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lwc: fix version
Date: Sun, 26 Jul 2026 00:32:29 +0000
Message-ID: <545804.patch.7aee0257a607@nixpkgs.nixlore.dev>
In-Reply-To: <545804@nixpkgs.nixlore.dev>
References: <545804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545804/commits/7aee0257a6078416f176bd367a56cf6846a1cbec
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lw/lwc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lw/lwc/package.nix b/pkgs/by-name/lw/lwc/package.nix
index 454060ef61f1..0b0215c2b914 100644
--- a/pkgs/by-name/lw/lwc/package.nix
+++ b/pkgs/by-name/lw/lwc/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lwc";
-  version = "unstable-2022-07-26";
+  version = "0.4.5-unstable-2022-07-26";
 
   src = fetchFromGitHub {
     owner = "timdp";
