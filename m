From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uftp: 5.0.3 -> 5.0.4
Date: Tue, 20 Oct 2026 12:55:30 +0000
Message-ID: <576389.patch.73cb1b07a2c1@nixpkgs.nixlore.dev>
In-Reply-To: <576389@nixpkgs.nixlore.dev>
References: <576389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576389/commits/73cb1b07a2c1c1872f16bc5798ed17cd94b92728
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/uftp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uf/uftp/package.nix b/pkgs/by-name/uf/uftp/package.nix
index 251be8bf7feb..e7dcd37df0de 100644
--- a/pkgs/by-name/uf/uftp/package.nix
+++ b/pkgs/by-name/uf/uftp/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uftp";
-  version = "5.0.3";
+  version = "5.0.4";
 
   src = fetchurl {
     url = "mirror://sourceforge/uftp-multicast/source-tar/uftp-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-y4ZowZsfELxjoW/6iT4gXcPshjYQN9R32AAyYOvEAIA=";
+    sha256 = "sha256-UN8/Dlnr1Z7RubyK+ZGgGH3xTZKBiP9fYsPWWtzRE6s=";
   };
 
   buildInputs = [ openssl ];
