From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peacock: 8.10.2 -> 8.11.0
Date: Sat, 28 Nov 2026 21:21:53 +0000
Message-ID: <594726.patch.4a58acb83deb@nixpkgs.nixlore.dev>
In-Reply-To: <594726@nixpkgs.nixlore.dev>
References: <594726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594726/commits/4a58acb83deb7823ece553265f8bbd57bbbbb61d
X-GitHub-Login: NyCodeGHG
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
index 6abfb848cb75..87ada8fd17de 100644
--- a/pkgs/by-name/pe/peacock/package.nix
+++ b/pkgs/by-name/pe/peacock/package.nix
@@ -13,13 +13,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "peacock";
-  version = "8.10.2";
+  version = "8.11.0";
 
   src = fetchFromGitHub {
     owner = "thepeacockproject";
     repo = "Peacock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ob7MJ0Xlj9QyphyP1l5PLLtwJjTG39KBdZkyG3B48C4=";
+    hash = "sha256-mBSD20S6wVX7goxh70Pad09b1hoOXnmVyaDIy9rKofw=";
   };
 
   patches = [
