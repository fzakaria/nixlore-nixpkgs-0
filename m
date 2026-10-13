From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: 2.5.1 -> 2.5.2
Date: Tue, 13 Oct 2026 17:25:16 +0000
Message-ID: <573696.patch.4fd1a4f4fc95@nixpkgs.nixlore.dev>
In-Reply-To: <573696@nixpkgs.nixlore.dev>
References: <573696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573696/commits/4fd1a4f4fc9542d806793c0c4395592c750287d4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hexpm/hex/compare/v2.5.1...v2.5.2
(cherry picked from commit 98df3341575f935def4355565dc8adc776dc0438)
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
