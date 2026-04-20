From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eta: 1.0.1 -> 1.0.1-unstable-2026-01-04
Date: Mon, 20 Apr 2026 18:28:39 +0000
Message-ID: <511823.patch.e3cf1b4b98fe@nixpkgs.nixlore.dev>
In-Reply-To: <511823@nixpkgs.nixlore.dev>
References: <511823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511823/commits/e3cf1b4b98feac6cc8731ea6fb072632337b82a7
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aioobe/eta/compare/v1.0.1...7027a4012e7c697be1c9af1a9f21bfae1bd4913b
---
 pkgs/by-name/et/eta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/eta/package.nix b/pkgs/by-name/et/eta/package.nix
index a0ba3a682422..5154b4feb65c 100644
--- a/pkgs/by-name/et/eta/package.nix
+++ b/pkgs/by-name/et/eta/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eta";
-  version = "1.0.1";
+  version = "1.0.1-unstable-2026-01-04";
 
   src = fetchFromGitHub {
     owner = "aioobe";
     repo = "eta";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-UQ8ZoxFAy5dKtXTLwPolPMd7YJeEjsK639RkGCMY6rU=";
+    rev = "7027a4012e7c697be1c9af1a9f21bfae1bd4913b";
+    hash = "sha256-18TOXDohyRGA0pmRyWgR9EPhKgZt+ZtkuTCFWbSnFlY=";
   };
 
   outputs = [
