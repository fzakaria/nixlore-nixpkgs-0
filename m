From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] monero-gui: 0.18.4.5 -> 0.18.4.7
Date: Wed, 08 Apr 2026 07:35:07 +0000
Message-ID: <507806.patch.cb1ffc66d655@nixpkgs.nixlore.dev>
In-Reply-To: <507806@nixpkgs.nixlore.dev>
References: <507806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507806/commits/cb1ffc66d655704201d5547449df560841e20eaa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/monero-project/monero-gui/compare/v0.18.4.5...v0.18.4.7
Changelog: https://github.com/monero-project/monero-gui/releases/tag/v0.18.4.7
(cherry picked from commit 321ba7833a3c07a36d62dd22e16588bf26455db5)
---
 pkgs/by-name/mo/monero-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
index efc61cd2ab54..824c0505a49e 100644
--- a/pkgs/by-name/mo/monero-gui/package.nix
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "monero-gui";
-  version = "0.18.4.5";
+  version = "0.18.4.7";
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero-gui";
     rev = "v${version}";
-    hash = "sha256-K275qry6PWeEh3g0EofkD8E4pO5uWGFoAGzdkj9kuvA=";
+    hash = "sha256-22v4KwtmjIkeQXfMdxCQr6TUdAEih6xwtNPbuzpQDZk=";
   };
 
   nativeBuildInputs = [
