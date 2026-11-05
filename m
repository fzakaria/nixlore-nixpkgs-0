From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] ocamlPackages.xenstore: 2.3.0 -> 2.4.1
Date: Thu, 05 Nov 2026 08:13:08 +0000
Message-ID: <583510.patch.f8c64f962842@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/f8c64f9628427c36577730f139ac1520e91eb4a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/xenstore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/xenstore/default.nix b/pkgs/development/ocaml-modules/xenstore/default.nix
index 7f06255953f6..31e80be86782 100644
--- a/pkgs/development/ocaml-modules/xenstore/default.nix
+++ b/pkgs/development/ocaml-modules/xenstore/default.nix
@@ -8,13 +8,13 @@
 
 buildDunePackage rec {
   pname = "xenstore";
-  version = "2.3.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "mirage";
     repo = "ocaml-xenstore";
     tag = "v${version}";
-    hash = "sha256-LaynsbCE/+2QfbQCOLZi8nw1rqmZtgrwAov9cSxYZw8=";
+    hash = "sha256-a90pCVpgW3xR1fXrXUaEMek4/0DBXq4ysmQKg3NxwE8=";
   };
 
   propagatedBuildInputs = [ lwt ];
