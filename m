From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: 3.99.3 -> 3.99.4
Date: Fri, 23 Oct 2026 20:59:37 +0000
Message-ID: <578050.patch.d7cb086b569e@nixpkgs.nixlore.dev>
In-Reply-To: <578050@nixpkgs.nixlore.dev>
References: <578050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578050/commits/d7cb086b569eb97a33fb9fec0638c78b5b84b6b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufflesecurity/trufflehog/compare/v3.99.3...v3.99.4

Changelog: https://github.com/trufflesecurity/trufflehog/releases/tag/v3.99.4
---
 pkgs/by-name/tr/trufflehog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trufflehog/package.nix b/pkgs/by-name/tr/trufflehog/package.nix
index b2985a4e739f..b8afdda24baa 100644
--- a/pkgs/by-name/tr/trufflehog/package.nix
+++ b/pkgs/by-name/tr/trufflehog/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trufflehog";
-  version = "3.99.3";
+  version = "3.99.4";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
     repo = "trufflehog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iPCdnDHbcU9E+jHhEiab5oEB1QiBV7vnyZPUxuAt4uE=";
+    hash = "sha256-tDK9KGRtGbiRIrSEerDAEPpGfPGXTX/7Ps01iSQ0ssw=";
   };
 
-  vendorHash = "sha256-FofhlVFYy6xqv7cjWGeEGtWeLSe2kHBq4ceBvz6KLMU=";
+  vendorHash = "sha256-cBeq71RNdc7Fiskc4NSft5dL+NKs5I2wQldkWCnbVFI=";
 
   nativeBuildInputs = [ makeWrapper ];
 
