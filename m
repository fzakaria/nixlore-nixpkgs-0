From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntpsec: 1.2.5 -> 1.2.6
Date: Thu, 22 Oct 2026 12:54:05 +0000
Message-ID: <577360.patch.26ecd1576dd9@nixpkgs.nixlore.dev>
In-Reply-To: <577360@nixpkgs.nixlore.dev>
References: <577360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577360/commits/26ecd1576dd95ff1422343a4ebab2c51046c4581
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntpsec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
index cbe4e2900c13..6283ff519762 100644
--- a/pkgs/by-name/nt/ntpsec/package.nix
+++ b/pkgs/by-name/nt/ntpsec/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntpsec";
-  version = "1.2.5";
+  version = "1.2.6";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://ftp.ntpsec.org/pub/releases/ntpsec-${finalAttrs.version}.tar.gz";
-    hash = "sha256-b7GRzdr2B+d1Sx9pFaGmHcQBiz5O7z0v+s7JYcloKUk=";
+    hash = "sha256-gCO+uaDIapPwv5TUP9OIxxpvpU2AvL10fYmZFRkbtZI=";
   };
 
   outputs = [
