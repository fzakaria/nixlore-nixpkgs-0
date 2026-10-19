From: "Jonas Dedden" <jonas.dedden@blackforestlabs.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberduck: 9.2.4.43667 -> 9.5.4.45528
Date: Mon, 19 Oct 2026 13:12:15 +0000
Message-ID: <575993.patch.881d5516cbf2@nixpkgs.nixlore.dev>
In-Reply-To: <575993@nixpkgs.nixlore.dev>
References: <575993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575993/commits/881d5516cbf28f2e8e0499567e86774e1ba40094
X-GitHub-Login: jonasdedden-bfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/cy/cyberduck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyberduck/package.nix b/pkgs/by-name/cy/cyberduck/package.nix
index fb23195c4578..de6361fb4812 100644
--- a/pkgs/by-name/cy/cyberduck/package.nix
+++ b/pkgs/by-name/cy/cyberduck/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cyberduck";
-  version = "9.2.4.43667";
+  version = "9.5.4.45528";
 
   src = fetchurl {
     url = "https://update.cyberduck.io/Cyberduck-${finalAttrs.version}.zip";
-    hash = "sha256-fTJoNdgp6EWdloejk7XG2lJh1NErxFRmvx2fZiwvWuc=";
+    hash = "sha256-k5h3etAb+scijbOZCu0cg0Q3pZlmTg8+J6aP61PLzr8=";
   };
   sourceRoot = ".";
 
