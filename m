From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {cutter,rizin}Plugins.sigdb: fix version
Date: Wed, 29 Jul 2026 00:50:27 +0000
Message-ID: <546896.patch.a347f31a77fc@nixpkgs.nixlore.dev>
In-Reply-To: <546896@nixpkgs.nixlore.dev>
References: <546896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546896/commits/a347f31a77fc083134dfdcf053ec094cbdde13ec
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rizin/sigdb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rizin/sigdb.nix b/pkgs/by-name/ri/rizin/sigdb.nix
index 5bbe6685ca8b..197577bf4d6b 100644
--- a/pkgs/by-name/ri/rizin/sigdb.nix
+++ b/pkgs/by-name/ri/rizin/sigdb.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "rizin-sigdb";
-  version = "unstable-2023-08-23";
+  version = "0-unstable-2023-08-23";
 
   src = fetchFromGitHub {
     owner = "rizinorg";
