From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msp430Newlib: set pname and version
Date: Wed, 18 Feb 2026 09:39:52 +0000
Message-ID: <491701.patch.1e3884e7a0af@nixpkgs.nixlore.dev>
In-Reply-To: <491701@nixpkgs.nixlore.dev>
References: <491701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491701/commits/1e3884e7a0af2be5f88121cb95ee8fef92a26ae2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/msp430/newlib.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/misc/msp430/newlib.nix b/pkgs/development/misc/msp430/newlib.nix
index b7a88a99de17..7c8b761585e2 100644
--- a/pkgs/development/misc/msp430/newlib.nix
+++ b/pkgs/development/misc/msp430/newlib.nix
@@ -6,7 +6,8 @@
 }:
 
 stdenvNoCC.mkDerivation {
-  name = "msp430-${newlib.name}";
+  pname = "msp430-${newlib.pname}";
+  inherit (newlib) version;
   inherit newlib;
   inherit msp430GccSupport;
 
