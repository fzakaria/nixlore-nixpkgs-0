From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yara: 4.5.7 -> 4.5.8
Date: Fri, 23 Oct 2026 20:58:58 +0000
Message-ID: <578049.patch.17b3b2533755@nixpkgs.nixlore.dev>
In-Reply-To: <578049@nixpkgs.nixlore.dev>
References: <578049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578049/commits/17b3b2533755d9862b9775572b6b6017111ee38c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VirusTotal/yara/compare/v4.5.7...v4.5.8

Changelog: https://github.com/VirusTotal/yara/releases/tag/v4.5.8
---
 pkgs/by-name/ya/yara/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yara/package.nix b/pkgs/by-name/ya/yara/package.nix
index 6a78cef1c4e4..6dd110905c24 100644
--- a/pkgs/by-name/ya/yara/package.nix
+++ b/pkgs/by-name/ya/yara/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yara";
-  version = "4.5.7";
+  version = "4.5.8";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4PK/GU02mcgMSkFllqGZ7zmswQb8b6bkfEWLoCGHo3E=";
+    hash = "sha256-SA68/fb24ml40TvwEzsT1sgQvEuq5/nV7UljErlpOWQ=";
   };
 
   nativeBuildInputs = [
