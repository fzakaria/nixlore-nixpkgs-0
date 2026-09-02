From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonraker: 0.10.0 -> 0.11.0
Date: Wed, 02 Sep 2026 05:59:53 +0000
Message-ID: <559011.patch.fa7ff883bdb7@nixpkgs.nixlore.dev>
In-Reply-To: <559011@nixpkgs.nixlore.dev>
References: <559011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559011/commits/fa7ff883bdb7a1849ea10919c99d7dcf60cc5905
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonraker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonraker/package.nix b/pkgs/by-name/mo/moonraker/package.nix
index 359392931708..374c6b6043d8 100644
--- a/pkgs/by-name/mo/moonraker/package.nix
+++ b/pkgs/by-name/mo/moonraker/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "moonraker";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "Arksine";
     repo = "moonraker";
     tag = "v${version}";
-    hash = "sha256-jprhbO3wQF/ozOf6VUrDYqNK0TstmLc4nZsZrB6hjOY=";
+    hash = "sha256-Nmfd5PJpuebov1LhEWD9dFVXFoPOPd7TfY3p8BzPB4M=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
