From: "Filip Trplan" <info@trplan.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] helpwire-operator: limit the platforms to 64-bit linux
Date: Sat, 15 Nov 2025 12:25:09 +0000
Message-ID: <461899.patch.14b3fd79f420@nixpkgs.nixlore.dev>
In-Reply-To: <461899@nixpkgs.nixlore.dev>
References: <461899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461899/commits/14b3fd79f4208bfc2c7a0489ff4c22188e9fa28d
X-GitHub-Login: filiptrplan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helpwire-operator/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helpwire-operator/package.nix b/pkgs/by-name/he/helpwire-operator/package.nix
index b1b4a3d4d0bb..111f60e0ce5c 100644
--- a/pkgs/by-name/he/helpwire-operator/package.nix
+++ b/pkgs/by-name/he/helpwire-operator/package.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation rec {
     homepage = "https://helpwire.app";
     license = licenses.unfreeRedistributable;
     mainProgram = "helpwire-operator";
-    platforms = platforms.unix;
+    platforms = [
+      "x86_64-linux"
+    ];
     inherit version;
   };
   src = fetchurl {
