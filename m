From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: 3.95.4 -> 3.95.5
Date: Fri, 05 Jun 2026 07:23:26 +0000
Message-ID: <528254.patch.4e2fff26fff4@nixpkgs.nixlore.dev>
In-Reply-To: <528254@nixpkgs.nixlore.dev>
References: <528254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528254/commits/4e2fff26fff4bf93f9d9583fc0a8625ee256e5b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufflesecurity/trufflehog/compare/v3.95.4...v3.95.5

Changelog: https://github.com/trufflesecurity/trufflehog/releases/tag/v3.95.5
---
 pkgs/by-name/tr/trufflehog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trufflehog/package.nix b/pkgs/by-name/tr/trufflehog/package.nix
index f965c8a23e4a..4430cbf6bfac 100644
--- a/pkgs/by-name/tr/trufflehog/package.nix
+++ b/pkgs/by-name/tr/trufflehog/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "trufflehog";
-  version = "3.95.4";
+  version = "3.95.5";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
