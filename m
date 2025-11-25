From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kopia-ui: 0.22.0 -> 0.22.2
Date: Tue, 25 Nov 2025 19:40:55 +0000
Message-ID: <465038.patch.6a10bd7db374@nixpkgs.nixlore.dev>
In-Reply-To: <465038@nixpkgs.nixlore.dev>
References: <465038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465038/commits/6a10bd7db374fd17e88033b489917e64cbdfc9ec
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kopia/kopia/releases/tag/v0.22.2
---
 pkgs/by-name/ko/kopia-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kopia-ui/package.nix b/pkgs/by-name/ko/kopia-ui/package.nix
index b2664d8cb913..621dc5cde92e 100644
--- a/pkgs/by-name/ko/kopia-ui/package.nix
+++ b/pkgs/by-name/ko/kopia-ui/package.nix
@@ -10,12 +10,12 @@
   kopia,
 }:
 let
-  version = "0.22.0";
+  version = "0.22.2";
   src = fetchFromGitHub {
     owner = "kopia";
     repo = "kopia";
     tag = "v${version}";
-    hash = "sha256-5ItNevLcZhAsYgxdJd2u62z9NkKyYUojWcRQgk/NTmU=";
+    hash = "sha256-UtyOMXX6Q0fhlnSMmI5d+0BHGvoWkPZbcm9B6vWG05Y=";
   };
 in
 buildNpmPackage {
