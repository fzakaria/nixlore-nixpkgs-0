From: "mtnash" <git@mtna.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] discourse: 2026.7.0 -> 2026.7.1
Date: Mon, 03 Aug 2026 04:58:40 +0000
Message-ID: <548675.patch.7191c8573c03@nixpkgs.nixlore.dev>
In-Reply-To: <548675@nixpkgs.nixlore.dev>
References: <548675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548675/commits/7191c8573c036c73af0193ed94ec60ca2e95666e
X-GitHub-Login: ashsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extremely minor update, only changed version and hash
---
 pkgs/servers/web-apps/discourse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 086d1d69eedb..6bf64f137a0c 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -54,13 +54,13 @@
 }:
 
 let
-  version = "2026.7.0";
+  version = "2026.7.1";
 
   src = fetchFromGitHub {
     owner = "discourse";
     repo = "discourse";
     rev = "v${version}";
-    sha256 = "sha256-rp1s/8bCWsDc0Z0Ia6NysL6byAD/sTQmEHHXwN3uUkE=";
+    sha256 = "sha256-sGygaOCygtDVjg8uBGdDVaRouUKib8aAukaBAY8aQ9w=";
   };
 
   pnpm = pnpm_10;
