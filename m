From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: 0.25.3-unstable-2026-10-23 -> 0.26.0
Date: Mon, 02 Nov 2026 19:32:36 +0000
Message-ID: <582371.patch.0473d16caf16@nixpkgs.nixlore.dev>
In-Reply-To: <582371@nixpkgs.nixlore.dev>
References: <582371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582371/commits/0473d16caf16f260bf2fc9005afd31e1a90b6531
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FreeTubeApp/FreeTube/releases/tag/v0.26.0-beta
Diff: https://github.com/FreeTubeApp/FreeTube/compare/59cdc37fe76128732a65d7567bb4a1141f87dd76...v0.26.0-beta

Not-cherry-picked-because: The fetcher for pnpm dependencies on `release-26.05` produces a different output compared to the fetcher on `master`
---
 pkgs/by-name/fr/freetube/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index d283688a5f31..04f89924e3f2 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "freetube";
-  version = "0.25.3-unstable-2026-10-23";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "FreeTubeApp";
     repo = "FreeTube";
-    rev = "59cdc37fe76128732a65d7567bb4a1141f87dd76";
-    hash = "sha256-C8/UCKfENOekXLNYCPwfERW3qmIaFGjd/5iAa2/mPTc=";
+    tag = "v${finalAttrs.version}-beta";
+    hash = "sha256-RaDpx24z3x+PfPBbPMs8ob37e+FqE6JSvDGbT827S8Q=";
   };
 
   __structuredAttrs = true;
@@ -58,7 +58,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-lr79nLk/zdKlE9fmmmipp1jqLqJu1oPjXGP4JFuWNts=";
+    hash = "sha256-XSiprjcNwSJYMSiQE+ahFIrSIrD5dUXMex5e1tEHzvQ=";
   };
 
   nativeBuildInputs = [
