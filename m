From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddrescue: 1.29.1 -> 1.30
Date: Sat, 03 Jan 2026 12:46:51 +0000
Message-ID: <476581.patch.0f98bbdb962b@nixpkgs.nixlore.dev>
In-Reply-To: <476581@nixpkgs.nixlore.dev>
References: <476581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476581/commits/0f98bbdb962b42b3b641723fe09e2dab63ba3994
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddrescue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddrescue/package.nix b/pkgs/by-name/dd/ddrescue/package.nix
index 406466805d20..710b1bb6c386 100644
--- a/pkgs/by-name/dd/ddrescue/package.nix
+++ b/pkgs/by-name/dd/ddrescue/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ddrescue";
-  version = "1.29.1";
+  version = "1.30";
 
   src = fetchurl {
     url = "mirror://gnu/ddrescue/ddrescue-${finalAttrs.version}.tar.lz";
-    sha256 = "sha256-3dfUXfAmgHg1ouxqucNl3y7xno3hpQ/+aIbNOR4E3XU=";
+    hash = "sha256-ImRiLTCdbIehz8GRSCkriFmmiOm8AtRwL1zU8oh0VUI=";
   };
 
   nativeBuildInputs = [ lzip ];
