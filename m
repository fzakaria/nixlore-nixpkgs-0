From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goshs: 2.0.0-beta.5 -> 2.0.1
Date: Wed, 15 Apr 2026 07:29:58 +0000
Message-ID: <510208.patch.0f1781a65ad4@nixpkgs.nixlore.dev>
In-Reply-To: <510208@nixpkgs.nixlore.dev>
References: <510208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510208/commits/0f1781a65ad4867af91d34b3ae1416fa22f76524
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrickhener/goshs/compare/v2.0.0-beta.5...v2.0.1

Changelog: https://github.com/patrickhener/goshs/releases/tag/refs/tags/v2.0.1
---
 pkgs/by-name/go/goshs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
index f93ab398f5ad..7be75e10a864 100644
--- a/pkgs/by-name/go/goshs/package.nix
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "goshs";
-  version = "2.0.0-beta.5";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "patrickhener";
     repo = "goshs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rbmHtVtHG8cdhFpVM5A8XlJbeB3Uh/OyUKqmYMPZeU8=";
+    hash = "sha256-Lh4jUz6dtbAwC9ErQrHe5FtxjHLL2gBRTSqLtj33GTc=";
   };
 
   vendorHash = "sha256-wn+t6xY4zUK6NE5kZSefHYGpMq5whFZ644ij5bDs50I=";
