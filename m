From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gh: 2.103.2 -> 2.103.3
Date: Wed, 28 Oct 2026 02:26:03 +0000
Message-ID: <579897.patch.303882baf71e@nixpkgs.nixlore.dev>
In-Reply-To: <579897@nixpkgs.nixlore.dev>
References: <579897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579897/commits/303882baf71ec8957c7032c9cd7186fbeacf1603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cli/cli/compare/v2.103.2...v2.103.3

Changelog: https://github.com/cli/cli/releases/tag/v2.103.3
(cherry picked from commit 12e6c8423f3a8388ac49e435b15dd891a17f61af)
---
 pkgs/by-name/gh/gh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index d69610fc00b9..291ac3c6931d 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.103.2";
+  version = "2.103.3";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,7 +23,7 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g79A0s6PZdALB9aWVZV12Om/2uKVE1Zac2aFkqwa7MQ=";
+    hash = "sha256-Wg8m6G5DbDk//nw7IEbR+ZcVG9TTFSzJ5cYJkGjhHMw=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
