From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gremlin-console: 3.7.4 -> 3.8.0
Date: Tue, 18 Nov 2025 12:35:33 +0000
Message-ID: <462877.patch.15a0f12d1207@nixpkgs.nixlore.dev>
In-Reply-To: <462877@nixpkgs.nixlore.dev>
References: <462877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462877/commits/15a0f12d120754ad22c230cbfa2a90b385619ede
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gremlin-console/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gremlin-console/package.nix b/pkgs/by-name/gr/gremlin-console/package.nix
index 8903b65b6dd9..763ffae47f7a 100644
--- a/pkgs/by-name/gr/gremlin-console/package.nix
+++ b/pkgs/by-name/gr/gremlin-console/package.nix
@@ -10,10 +10,10 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "gremlin-console";
-  version = "3.7.4";
+  version = "3.8.0";
   src = fetchzip {
     url = "https://downloads.apache.org/tinkerpop/${version}/apache-tinkerpop-gremlin-console-${version}-bin.zip";
-    sha256 = "sha256-Z971M4W359WKs2NjLeWej5IVHnFu5LLsffxl0jraB60=";
+    sha256 = "sha256-vTv2a3+Ezd87ph4BnRaypPuUz0/s8DFcHVsKaURucTY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
