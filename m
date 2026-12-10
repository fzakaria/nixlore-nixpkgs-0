From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] chuckya: 0-unstable-2026-12-07 -> 0-unstable-2026-12-08
Date: Thu, 10 Dec 2026 17:36:24 +0000
Message-ID: <600436.patch.c12fb2240e60@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/c12fb2240e600bcb9f4cc5e028ce1918d78cb9c0
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chuckya/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chuckya/package.nix b/pkgs/by-name/ch/chuckya/package.nix
index 7553fbe0bcff..25b84cc13872 100644
--- a/pkgs/by-name/ch/chuckya/package.nix
+++ b/pkgs/by-name/ch/chuckya/package.nix
@@ -14,14 +14,14 @@ let
   src = fetchFromGitHub {
     owner = "TheEssem";
     repo = "mastodon";
-    rev = "61828a5da22bddfeaab0f70612544323946a9c56";
-    hash = "sha256-MjXD1DheYgeneh/XHCVlQ9ea0wjhe3+I/zvLePN4C3k=";
+    rev = "c13f19b9e197a8227fe8f323878af28073e0f353";
+    hash = "sha256-xBrSS1fruccud4ygFB/2Lel6w4aP4EE0YQMWuOLQmHs=";
   };
 in
 
 (mastodon.override {
   pname = "chuckya";
-  version = "0-unstable-2026-12-07";
+  version = "0-unstable-2026-12-08";
 
   srcOverride = applyPatches { inherit src patches; };
 
