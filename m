From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ashell: 0.11.0 -> 0.12.1
Date: Tue, 17 Nov 2026 09:56:11 +0000
Message-ID: <589432.patch.513ee24de402@nixpkgs.nixlore.dev>
In-Reply-To: <589432@nixpkgs.nixlore.dev>
References: <589432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589432/commits/513ee24de402cb671e9228c2dd0c0168556a8da1
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MalpenZibo/ashell/compare/refs/tags/0.11.0...0.12.1
---
 pkgs/by-name/as/ashell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
index 86decd6f9452..e6942ae6fedf 100644
--- a/pkgs/by-name/as/ashell/package.nix
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -16,16 +16,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ashell";
-  version = "0.11.0";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "MalpenZibo";
     repo = "ashell";
     tag = finalAttrs.version;
-    hash = "sha256-mBbKWTA/mN5yJy6AUoJ3AzNYVvjSKuM7bS81B3RcMLY=";
+    hash = "sha256-ODf/QZAOrL8fHEpJmH7v0HEIbOKIqPqulOMvLrIEiSI=";
   };
 
-  cargoHash = "sha256-vc1aV7NOwfRrb1RUnpGyMJ6KXjcYicM4QyrBd5Q9P1A=";
+  cargoHash = "sha256-sw1Y6Xw9QbX2S0+qpjh5jaX9+wBlg3BdzfHac1f+7NQ=";
 
   nativeBuildInputs = [
     pkg-config
