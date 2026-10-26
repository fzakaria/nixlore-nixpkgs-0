From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: 2.5.4 -> 2.6.0
Date: Mon, 26 Oct 2026 02:53:53 +0000
Message-ID: <579060.patch.203de0c3ec34@nixpkgs.nixlore.dev>
In-Reply-To: <579060@nixpkgs.nixlore.dev>
References: <579060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579060/commits/203de0c3ec348983a539d6b0e26fdc3b36659303
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hexpm/hex/compare/v2.5.4...v2.6.0
---
 pkgs/development/beam-modules/hex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index b34b350907ff..46067987cf55 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -19,13 +19,13 @@ let
     self:
     stdenv.mkDerivation rec {
       pname = "hex";
-      version = "2.5.4";
+      version = "2.6.0";
 
       src = fetchFromGitHub {
         owner = "hexpm";
         repo = "hex";
         rev = "v${version}";
-        sha256 = "sha256-lOoD6mzctGk9xHNJiribDMVWQ9xrr2N5eluJalirESk=";
+        sha256 = "sha256-13WsOshHhGK+Df/Lr6GqaOFvttcLrk7cbTS1NsQXMvY=";
       };
 
       postPatch = ''
