From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss: 3.112.5 -> 3.125
Date: Wed, 21 Oct 2026 09:46:38 +0000
Message-ID: <576758.patch.eb4727289274@nixpkgs.nixlore.dev>
In-Reply-To: <576758@nixpkgs.nixlore.dev>
References: <576758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576758/commits/eb47272892743037919f517a8e3bc93a82e44baf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/esr.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nss/esr.nix b/pkgs/development/libraries/nss/esr.nix
index b2f2f54591b3..4b5b795664fe 100644
--- a/pkgs/development/libraries/nss/esr.nix
+++ b/pkgs/development/libraries/nss/esr.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "3.112.5";
-  hash = "sha256-+u29CbE5IyapF5w4IeBXDiiNK7usVn30C08G5FWVC88=";
+  version = "3.125";
+  hash = "sha256-pIRoFJYsQZzI+hJcNzTX+WT91tfXDygWE0RrirfyBPc=";
   filename = "esr.nix";
-  versionRegex = "NSS_(3)_(112)(?:_(\\d+))?_RTM";
+  versionRegex = "NSS_(3)_(125)(?:_(\\d+))?_RTM";
 }
