From: "Jimmi Dyson" <jimmidyson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] govulncheck: Build with latest go
Date: Thu, 14 Aug 2025 14:12:38 +0000
Message-ID: <433684.patch.90590b2e032e@nixpkgs.nixlore.dev>
In-Reply-To: <433684@nixpkgs.nixlore.dev>
References: <433684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433684/commits/90590b2e032eee24405b10a8ac80b0dc86a0292c
X-GitHub-Login: jimmidyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Govulncheck should always be built with latest available version of Go.
---
 pkgs/by-name/go/govulncheck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/govulncheck/package.nix b/pkgs/by-name/go/govulncheck/package.nix
index 61e8f0a3ddf2..a6d2d6e8f365 100644
--- a/pkgs/by-name/go/govulncheck/package.nix
+++ b/pkgs/by-name/go/govulncheck/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  buildGo124Module,
+  buildGoLatestModule,
   fetchFromGitHub,
   replaceVars,
 }:
 
-buildGo124Module rec {
+buildGoLatestModule rec {
   pname = "govulncheck";
   version = "1.1.4";
 
