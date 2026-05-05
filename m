From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/93] bt-fw-converter: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:25 +0000
Message-ID: <516961.patch.d9033557992c@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/d9033557992c11b96b89cc5da33fd5ab137599f0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/bt-fw-converter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/bt-fw-converter/package.nix b/pkgs/by-name/bt/bt-fw-converter/package.nix
index bd79c982f3ee..bac08586345b 100644
--- a/pkgs/by-name/bt/bt-fw-converter/package.nix
+++ b/pkgs/by-name/bt/bt-fw-converter/package.nix
@@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
   ];
 
   unpackCmd = ''
-    mkdir -p ${pname}-${version}
-    cp $src ${pname}-${version}/bt-fw-converter.pl
+    mkdir -p bt-fw-converter-${version}
+    cp $src bt-fw-converter-${version}/bt-fw-converter.pl
   '';
 
   installPhase = ''
