From: "OttNorml" <2350859+ottnorml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.3.13 -> 0.4.4
Date: Tue, 02 Jun 2026 17:23:49 +0000
Message-ID: <527219.patch.02c36547a4e2@nixpkgs.nixlore.dev>
In-Reply-To: <527219@nixpkgs.nixlore.dev>
References: <527219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527219/commits/02c36547a4e27c0474de8f6bd32397092f62e69a
X-GitHub-Login: ottnorml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/j178/prek/compare/v0.3.13...v0.4.4

Changelog: https://github.com/j178/prek/blob/v0.4.4/CHANGELOG.md
---
 pkgs/by-name/pr/prek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 4f4920e06410..7d791d9cd57e 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.3.13";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OPH1H571jw0b8EsyzRcVdG54sQ7KeOclmnHCeVGteRI=";
+    hash = "sha256-PAEmRQ5Vro83fkegOWsdY59U7WAQxBPSEalzxZV6K4o=";
   };
 
-  cargoHash = "sha256-lvB09qOvVXmSdhR1TRJQ3rvYyn6cFSOGpogJZDajPuQ=";
+  cargoHash = "sha256-EmlR6Lmt5XR0uS/y3FqY5yGNeVBSdtLtEGH9jZLcP2o=";
 
   nativeBuildInputs = [
     installShellFiles
