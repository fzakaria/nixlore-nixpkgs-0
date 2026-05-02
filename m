From: "arita" <53350098+neutralalice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp: 1.9.1 -> 1.10.0
Date: Sat, 02 May 2026 09:38:45 +0000
Message-ID: <515803.patch.6cbad03c7951@nixpkgs.nixlore.dev>
In-Reply-To: <515803@nixpkgs.nixlore.dev>
References: <515803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515803/commits/6cbad03c7951b8371eb591877751d410175d9bdc
X-GitHub-Login: neutralalice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tlp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index c85c5ba129f6..bb73ae84acb4 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -30,13 +30,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "tlp";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "linrunner";
     repo = "TLP";
     rev = version;
-    hash = "sha256-23B+KV0VrvfSneKIFB9sm9iZZm8uZRk+r60W13++J4g=";
+    hash = "sha256-90CHjni+bEsXO7HGttHkmLsvzKM1TbRtiZMapfjlOqU=";
   };
 
   # XXX: See patch files for relevant explanations.
