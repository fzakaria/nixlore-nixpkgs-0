From: "jasonfen" <jasonfen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-space-program: 0.70.0 -> 0.71.0
Date: Mon, 30 Nov 2026 14:28:19 +0000
Message-ID: <595585.patch.79bcf3b09b21@nixpkgs.nixlore.dev>
In-Reply-To: <595585@nixpkgs.nixlore.dev>
References: <595585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595585/commits/79bcf3b09b21bd02d63c8ac2702c7174e5c7b43f
X-GitHub-Login: jasonfen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminal-space-program/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
index f78e140938c3..be9255d0dee4 100644
--- a/pkgs/by-name/te/terminal-space-program/package.nix
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -7,14 +7,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terminal-space-program";
-  version = "0.70.0";
+  version = "0.71.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasonfen";
     repo = "terminal-space-program";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j0GBzW6Yz7e2I7LPdjj5c56vlF6FCQ1sIqQ3lEZw2xg=";
+    hash = "sha256-oQMZoop5slPmW27rIuHY6u4naSwG+gs1P+t5uOeEpVM=";
   };
 
   vendorHash = "sha256-DtzGzLe5HMasMZdfO3h1VTBKGFuANyQExY/2mireTEE=";
