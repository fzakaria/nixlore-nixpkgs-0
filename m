From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] element-call: 0.22.0 -> 0.23.0
Date: Mon, 02 Nov 2026 13:11:55 +0000
Message-ID: <582228.patch.7d844a237b96@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/7d844a237b962a1aed57fc5255664d7e2bdfab65
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/element-hq/element-call/compare/v0.22.0...v0.23.0

Changelog: https://github.com/element-hq/element-call/releases/tag/v0.23.0
(cherry picked from commit e9f70d4a8e8c718123f1d8762deb40bd0fd07579)
---
 pkgs/by-name/el/element-call/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index a5085fb6c267..9ebaf4596707 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -58,13 +58,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-call";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-call";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nYW7KOz6lDWvgXTYrVQmpwo3uGqSCMnC3nU2kBgUnlA=";
+    hash = "sha256-xDhU8y480MXZ9Zo5C6b7ykL73D9faouI95df0CEMaBM=";
   };
 
   pnpmDeps = fetchPnpmDeps {
