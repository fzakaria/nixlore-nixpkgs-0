From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidsoap: 2.3.3 -> 2.4.0
Date: Sat, 20 Sep 2025 09:33:55 +0000
Message-ID: <444575.patch.a781ef33b1af@nixpkgs.nixlore.dev>
In-Reply-To: <444575@nixpkgs.nixlore.dev>
References: <444575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444575/commits/a781ef33b1afbf9955aa6ea85a6134fda86928f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/liquidsoap/full.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
index 9e1d921b3541..b68373f5e2a7 100644
--- a/pkgs/tools/audio/liquidsoap/full.nix
+++ b/pkgs/tools/audio/liquidsoap/full.nix
@@ -23,7 +23,7 @@
 
 let
   pname = "liquidsoap";
-  version = "2.3.3";
+  version = "2.4.0";
 in
 stdenv.mkDerivation {
   inherit pname version;
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
     owner = "savonet";
     repo = "liquidsoap";
     rev = "refs/tags/v${version}";
-    hash = "sha256-EQFWFtgWvwsV+ZhO36Sd7mpxYOnd4Vv6Z+6xsgi335k=";
+    hash = "sha256-PVaprBzjdVc4qhzHrBdjU/z03aUdacj4TjT0Gywv7js=";
   };
 
   postPatch = ''
