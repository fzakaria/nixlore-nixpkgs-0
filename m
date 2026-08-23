From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alterx: add ldflags
Date: Sun, 23 Aug 2026 12:17:41 +0000
Message-ID: <555726.patch.00c7888f3d14@nixpkgs.nixlore.dev>
In-Reply-To: <555726@nixpkgs.nixlore.dev>
References: <555726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555726/commits/00c7888f3d14d6ddb68c7dae62d7fed43c5911e1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alterx/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/al/alterx/package.nix b/pkgs/by-name/al/alterx/package.nix
index 4a7b47f5d3b5..8787bcb50893 100644
--- a/pkgs/by-name/al/alterx/package.nix
+++ b/pkgs/by-name/al/alterx/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "alterx";
   version = "0.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "alterx";
@@ -17,6 +19,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-13ODJNo6xbQkubaGJT3svFbOLbdsHluTCp1Gom+jYeU=";
 
+  ldflags = [ "-s" ];
+
   meta = {
     description = "Fast and customizable subdomain wordlist generator using DSL";
     homepage = "https://github.com/projectdiscovery/alterx";
