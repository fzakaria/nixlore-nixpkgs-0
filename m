From: "Abdurrahman Hussain" <2321000+abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziggity: 0.62.0 -> 0.66.0
Date: Mon, 23 Nov 2026 05:07:49 +0000
Message-ID: <591965.patch.5081aeae335d@nixpkgs.nixlore.dev>
In-Reply-To: <591965@nixpkgs.nixlore.dev>
References: <591965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591965/commits/5081aeae335dbac7c4077bcf59e60979fa79296c
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simoarpe/ziggity/compare/v0.62.0...v0.66.0

Changelog: https://github.com/simoarpe/ziggity/releases/tag/v0.66.0
---
 pkgs/by-name/zi/ziggity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziggity/package.nix b/pkgs/by-name/zi/ziggity/package.nix
index 986ceec5b875..22852dbbeeb1 100644
--- a/pkgs/by-name/zi/ziggity/package.nix
+++ b/pkgs/by-name/zi/ziggity/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziggity";
-  version = "0.62.0";
+  version = "0.66.0";
 
   src = fetchFromGitHub {
     owner = "simoarpe";
     repo = "ziggity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QnG99z3v9Eba3XAfH0+SSsDpp0D2UyQyIGDl00yW5wg=";
+    hash = "sha256-QAW2cXr2pBLDD08rPye2ALWk0VvXoped3c0OtDb02W4=";
   };
 
   zigDeps = zig.fetchDeps {
