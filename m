From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regex-tui: 0.6.0 -> 0.7.0
Date: Sat, 21 Feb 2026 22:57:34 +0000
Message-ID: <492881.patch.c246f8e09f0f@nixpkgs.nixlore.dev>
In-Reply-To: <492881@nixpkgs.nixlore.dev>
References: <492881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492881/commits/c246f8e09f0f63ea2e0d1c9b0e1271624b6dfba8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regex-tui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/regex-tui/package.nix b/pkgs/by-name/re/regex-tui/package.nix
index db62fcdeecd5..dc8fc40459be 100644
--- a/pkgs/by-name/re/regex-tui/package.nix
+++ b/pkgs/by-name/re/regex-tui/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "regex-tui";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "vitor-mariano";
     repo = "regex-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-69bchXYcak1uYlAAjO14ejUMkTtkSc+8RhOjvMUJUQg=";
+    hash = "sha256-bOm3+j53n2dbgklcISUgSA8AhURjaK/QBGlge56SGfw=";
   };
 
   vendorHash = "sha256-roio+b3SLO36owTXkPazYwzWF9aWjiaUhggjm6S70Jw=";
