From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] gh: 2.103.1 -> 2.103.2
Date: Thu, 29 Oct 2026 01:01:33 +0000
Message-ID: <580329.patch.e8404d892365@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/e8404d892365d9d8d10bd0ef00e4da21a30d7b8e
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cli/cli/compare/v2.103.1...v2.103.2

Changelog: https://github.com/cli/cli/releases/tag/v2.103.2
(cherry picked from commit bae2e34fa6840a53b9c9ed7517c75d706d1df700)
---
 pkgs/by-name/gh/gh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 1dd5e2201272..d69610fc00b9 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.103.1";
+  version = "2.103.2";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,7 +23,7 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pM7qOjN6wZaj17/C9uY8oiEM1zKaesMDL9AsBwvUcgo=";
+    hash = "sha256-g79A0s6PZdALB9aWVZV12Om/2uKVE1Zac2aFkqwa7MQ=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
