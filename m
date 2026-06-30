From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: 2.4.2 -> 2.5.0
Date: Tue, 30 Jun 2026 00:27:47 +0000
Message-ID: <536851.patch.8b26bde917b1@nixpkgs.nixlore.dev>
In-Reply-To: <536851@nixpkgs.nixlore.dev>
References: <536851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536851/commits/8b26bde917b1e06e2f83b9ccc884ee13093fbec3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hexpm/hex/compare/v2.4.2...v2.5.0
(cherry picked from commit eaf01929d4e4b560767ae82603b67f848dfdf4fc)
---
 pkgs/development/beam-modules/hex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index 05143c682196..9a5f9f257260 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -18,13 +18,13 @@ let
     self:
     stdenv.mkDerivation rec {
       pname = "hex";
-      version = "2.4.2";
+      version = "2.5.0";
 
       src = fetchFromGitHub {
         owner = "hexpm";
         repo = "hex";
         rev = "v${version}";
-        sha256 = "sha256-+deoFCHs2paABaZInyknwdQJafJ/DO0EnqscPUiL6rY=";
+        sha256 = "sha256-Lt+dpIKtowvt96MhMcYkt3f6h2KN1uyJDkRxOUEIYY4=";
       };
 
       setupHook = writeText "setupHook.sh" ''
