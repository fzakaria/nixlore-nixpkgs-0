From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 0.12.1 -> 0.13.5
Date: Mon, 29 Sep 2025 14:26:19 +0000
Message-ID: <447191.patch.5225cc52e10a@nixpkgs.nixlore.dev>
In-Reply-To: <447191@nixpkgs.nixlore.dev>
References: <447191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447191/commits/5225cc52e10adeca7d7547c6e93e7f7c9bc99b13
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sst/opencode/releases/tag/v0.13.2
https://github.com/sst/opencode/releases/tag/v0.13.3
https://github.com/sst/opencode/releases/tag/v0.13.4
https://github.com/sst/opencode/releases/tag/v0.13.5
---
 pkgs/by-name/op/opencode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 4a46904cf50a..fcab7e363bf6 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -22,12 +22,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "0.12.1";
+  version = "0.13.5";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZpxHLZIc9bBzPJyvDHMjuaTEzZsHwafoBihKxe8Pr3U=";
+    hash = "sha256-GiByJg4NpllA4N4QGSyWsBNqKqKIdxicIjQpc7mHgEs=";
   };
 
   tui = buildGoModule {
