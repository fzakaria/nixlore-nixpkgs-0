From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: 3.99.9 -> 3.100.0
Date: Fri, 20 Nov 2026 13:03:37 +0000
Message-ID: <590851.patch.b6b247355e65@nixpkgs.nixlore.dev>
In-Reply-To: <590851@nixpkgs.nixlore.dev>
References: <590851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590851/commits/b6b247355e65d42b808154570daf747c47def799
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufflesecurity/trufflehog/compare/v3.99.9...v3.100.0

Changelog: https://github.com/trufflesecurity/trufflehog/releases/tag/v3.100.0
---
 pkgs/by-name/tr/trufflehog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trufflehog/package.nix b/pkgs/by-name/tr/trufflehog/package.nix
index 8ba05e865346..35a20434a7b8 100644
--- a/pkgs/by-name/tr/trufflehog/package.nix
+++ b/pkgs/by-name/tr/trufflehog/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trufflehog";
-  version = "3.99.9";
+  version = "3.100.0";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
     repo = "trufflehog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TFAACsJr4kqr9jXXA5oFPu2RetFPJu1pRmicuozKEQQ=";
+    hash = "sha256-65uloj51hl0lHVir+spKh18mQ3iN1WDDdPykWAGuGfA=";
   };
 
-  vendorHash = "sha256-P1I9GnCXbTS3Es01SD8TtIunb2TiePFTU4qlB5AxM+0=";
+  vendorHash = "sha256-feYddjf0JM9xGX0hVvzUOq6fzFKKvS9WuMmqPoLZ4rE=";
 
   nativeBuildInputs = [ makeWrapper ];
 
