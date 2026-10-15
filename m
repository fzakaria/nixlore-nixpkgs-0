From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: 2.5.2 -> 2.5.3
Date: Thu, 15 Oct 2026 02:57:02 +0000
Message-ID: <574226.patch.6fac5f2eb10c@nixpkgs.nixlore.dev>
In-Reply-To: <574226@nixpkgs.nixlore.dev>
References: <574226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574226/commits/6fac5f2eb10cb1e5e5979a980bbd4821f837c22c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hexpm/hex/compare/v2.5.2...v2.5.3
---
 pkgs/development/beam-modules/hex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index 1f254864877f..1685808ee388 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -18,13 +18,13 @@ let
     self:
     stdenv.mkDerivation rec {
       pname = "hex";
-      version = "2.5.2";
+      version = "2.5.3";
 
       src = fetchFromGitHub {
         owner = "hexpm";
         repo = "hex";
         rev = "v${version}";
-        sha256 = "sha256-7g4axCdKQw4zfezUu5XggMG+ejeV8/6/rWGzNLlCTyQ=";
+        sha256 = "sha256-ckqHN6SCFOKZd9XBxMQB/qzt0g6cCYMm1gA0LYtKsHE=";
       };
 
       setupHook = writeText "setupHook.sh" ''
