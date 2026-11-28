From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peacock: 8.10.2 -> 8.11.0
Date: Sat, 28 Nov 2026 20:50:37 +0000
Message-ID: <594712.patch.084064e9a1b1@nixpkgs.nixlore.dev>
In-Reply-To: <594712@nixpkgs.nixlore.dev>
References: <594712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594712/commits/084064e9a1b133f1115e2df063f814f1d430b8f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thepeacockproject/Peacock/compare/v8.10.2...v8.11.0

Changelog: https://github.com/thepeacockproject/Peacock/releases/tag/v8.11.0
(cherry picked from commit cee7f9b9ac872825b9ede1df4acfe9c45b54ebd5)
---
 pkgs/by-name/pe/peacock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peacock/package.nix b/pkgs/by-name/pe/peacock/package.nix
index d6862f5483cd..855dfc417896 100644
--- a/pkgs/by-name/pe/peacock/package.nix
+++ b/pkgs/by-name/pe/peacock/package.nix
@@ -14,13 +14,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "peacock";
-  version = "8.10.2";
+  version = "8.11.0";
 
   src = fetchFromGitHub {
     owner = "thepeacockproject";
     repo = "Peacock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yEJLVAUeSRUwPjg6gMz/EHZmR2uNvsG7TnKE+3YTVSI=";
+    hash = "sha256-X6xX6zgLBJgRmbXx60nZu0smEVJm7X2wxuO47DOSQjU=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/thepeacockproject/Peacock/blob/master/package.json#L107
