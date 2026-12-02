From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headplane: 0.8.1 -> 0.8.2
Date: Wed, 02 Dec 2026 12:06:47 +0000
Message-ID: <596576.patch.aba9aafee479@nixpkgs.nixlore.dev>
In-Reply-To: <596576@nixpkgs.nixlore.dev>
References: <596576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596576/commits/aba9aafee479fd3fe2189fcaa421a6ba9f44a048
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tale/headplane/compare/v0.8.1...v0.8.2

Changelog: https://github.com/tale/headplane/releases/tag/v0.8.2
(cherry picked from commit 9ab2f0dfc72448abf6e940108cd08deb4624af97)
---
 pkgs/by-name/he/headplane/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
index c4b29774fdad..ec1317096e5f 100644
--- a/pkgs/by-name/he/headplane/package.nix
+++ b/pkgs/by-name/he/headplane/package.nix
@@ -13,14 +13,14 @@
 }:
 let
   pname = "headplane";
-  version = "0.8.1";
+  version = "0.8.2";
   goVendorHash = "sha256-Unjq1QCckuY+xO4HLaNfMJbsjSSv9WYAYeb5OqOR/P0=";
-  pnpmDepsHash = "sha256-dVhVzjhNdMmI0myNmZzjxexgvQftSyezOozps1s5c98=";
+  pnpmDepsHash = "sha256-EbEmOdc9OnhHnOO3iFafIcjRfxqXiWZBJ2yI25hnABY=";
   src = fetchFromGitHub {
     owner = "tale";
     repo = "headplane";
     tag = "v${version}";
-    hash = "sha256-xs1oFlrDTSCjhEHYj3XfSNg+3qQEtDCaR526tesOtk4=";
+    hash = "sha256-U9nH7PKswmF/Um55LOVlz1TR6Vy8dn8+ORKWlw1N1sc=";
   };
 
   headplaneSshWasm = buildGo127Module {
