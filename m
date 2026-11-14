From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sish: 2.23.0 -> 4.0.0
Date: Sat, 14 Nov 2026 12:28:00 +0000
Message-ID: <588129.patch.9b7737c622f5@nixpkgs.nixlore.dev>
In-Reply-To: <588129@nixpkgs.nixlore.dev>
References: <588129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588129/commits/9b7737c622f59a291c9956980306314db52dafe6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/antoniomika/sish/compare/v2.23.0...v4.0.0

Changelog: https://github.com/antoniomika/sish/releases/tag/v4.0.0
---
 pkgs/by-name/si/sish/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sish/package.nix b/pkgs/by-name/si/sish/package.nix
index 26bc0828a2f1..2f39164f8f88 100644
--- a/pkgs/by-name/si/sish/package.nix
+++ b/pkgs/by-name/si/sish/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sish";
-  version = "2.23.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "antoniomika";
     repo = "sish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8C4Xh9OX5pmaQ12Guu3y/jw8nIfy6DV0nduAH6hlImM=";
+    hash = "sha256-MI43Wlan6jZXemEiuThZP13JpPy+YKqzOXudV+pi16k=";
   };
 
-  vendorHash = "sha256-U+gMlfDTEt9//SRLJA5yx/VZhwFGuMpTCnCfw9Nck+0=";
+  vendorHash = "sha256-MctSqmXwQsHyq9qHV2uo/J05JG7QDh86+6rVIZG2cQw=";
 
   ldflags = [
     "-s"
