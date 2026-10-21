From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: 2026.10.1 -> 2026.10.3
Date: Wed, 21 Oct 2026 10:02:00 +0000
Message-ID: <576762.patch.6ed958b166ec@nixpkgs.nixlore.dev>
In-Reply-To: <576762@nixpkgs.nixlore.dev>
References: <576762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576762/commits/6ed958b166ece07c2ef51894610b876cbcda6a93
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cloudflare/cloudflared/releases/tag/2026.10.3
Diff: https://github.com/cloudflare/cloudflared/compare/2026.10.1...2026.10.3

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/cl/cloudflared/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
index 10932c387536..e5a980f64637 100644
--- a/pkgs/by-name/cl/cloudflared/package.nix
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -9,13 +9,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cloudflared";
-  version = "2026.10.1";
+  version = "2026.10.3";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cloudflared";
     tag = finalAttrs.version;
-    hash = "sha256-dbpFR4X7Y+4BzwrHoJ6UGWZ+pwtggnsh00ETFAbfFoY=";
+    hash = "sha256-k1OMkHHItOT5VHhQqgC8ODm/RCJEtwtZi0Lxyf/esLg=";
   };
 
   vendorHash = "sha256-KqTLXEm0jxJ1TsyYzxAwYMe8niIgJxBHQPz/aZKmS40=";
