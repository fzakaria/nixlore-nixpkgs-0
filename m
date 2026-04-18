From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jjui: 0.10.2 -> 0.10.3
Date: Sat, 18 Apr 2026 08:30:24 +0000
Message-ID: <511104.patch.0cd964822afa@nixpkgs.nixlore.dev>
In-Reply-To: <511104@nixpkgs.nixlore.dev>
References: <511104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511104/commits/0cd964822afa00a97afb5dc8899838be4f12e598
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/idursun/jjui/releases/tag/v0.10.3
Diff: https://github.com/idursun/jjui/compare/v0.10.2...v0.10.3
---
 pkgs/by-name/jj/jjui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
index da5ad2fd5f72..0696e9ee61c0 100644
--- a/pkgs/by-name/jj/jjui/package.nix
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGo125Module (finalAttrs: {
   pname = "jjui";
-  version = "0.10.2";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "idursun";
     repo = "jjui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VTaOd5LSBxo6EhTyjoyAqX+wTEcm88qIgUCcd+TRYY4=";
+    hash = "sha256-8ckAZb6wNCkocQl2v0VCIii64W5B7VG8LFlnwhQIAT4=";
   };
 
-  vendorHash = "sha256-GDYgZI6X7UwnyKXOJVmqXXtm4ulA10uuX5MeqKVTheA=";
+  vendorHash = "sha256-AJlJ9iHkkWNS8a4oGt8AG89StjMH9UH3WuOcZwa3VS8=";
 
   ldflags = [ "-X main.Version=${finalAttrs.version}" ];
 
