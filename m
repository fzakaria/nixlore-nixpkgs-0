From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helmholtz: set pname and version
Date: Wed, 11 Feb 2026 22:31:35 +0000
Message-ID: <489563.patch.72f400b89025@nixpkgs.nixlore.dev>
In-Reply-To: <489563@nixpkgs.nixlore.dev>
References: <489563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489563/commits/72f400b89025c9520d9fb1375aa212e7aebc0f73
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmholtz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helmholtz/package.nix b/pkgs/by-name/he/helmholtz/package.nix
index ea90db2b4cff..05b797a40ec0 100644
--- a/pkgs/by-name/he/helmholtz/package.nix
+++ b/pkgs/by-name/he/helmholtz/package.nix
@@ -7,7 +7,8 @@
 }:
 
 stdenv.mkDerivation {
-  name = "helmholtz";
+  pname = "helmholtz";
+  version = "1.0";
 
   src = fetchurl {
     url = "https://www.katjaas.nl/helmholtz/helmholtz~.zip";
