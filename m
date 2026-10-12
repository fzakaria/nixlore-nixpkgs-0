From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: 2.5.1 -> 2.5.2
Date: Mon, 12 Oct 2026 18:52:28 +0000
Message-ID: <573314.patch.98df3341575f@nixpkgs.nixlore.dev>
In-Reply-To: <573314@nixpkgs.nixlore.dev>
References: <573314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573314/commits/98df3341575f935def4355565dc8adc776dc0438
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hexpm/hex/compare/v2.5.1...v2.5.2
---
 pkgs/development/beam-modules/hex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index b85f22ce547b..1f254864877f 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -18,13 +18,13 @@ let
     self:
     stdenv.mkDerivation rec {
       pname = "hex";
-      version = "2.5.1";
+      version = "2.5.2";
 
       src = fetchFromGitHub {
         owner = "hexpm";
         repo = "hex";
         rev = "v${version}";
-        sha256 = "sha256-1xiv8FWX8fk9WBoJXCUfgFN9lo7ClMVUBYb1mmr6u9U=";
+        sha256 = "sha256-7g4axCdKQw4zfezUu5XggMG+ejeV8/6/rWGzNLlCTyQ=";
       };
 
       setupHook = writeText "setupHook.sh" ''
