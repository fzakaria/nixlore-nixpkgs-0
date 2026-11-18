From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] send: 3.5.0 -> 3.5.1
Date: Wed, 18 Nov 2026 16:23:30 +0000
Message-ID: <589983.patch.cbed1fbb1e51@nixpkgs.nixlore.dev>
In-Reply-To: <589983@nixpkgs.nixlore.dev>
References: <589983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589983/commits/cbed1fbb1e518f38d3e339e18faaac5fa0312b33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/send/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/send/package.nix b/pkgs/by-name/se/send/package.nix
index 65bcc00f13ba..4eb5d82dea4e 100644
--- a/pkgs/by-name/se/send/package.nix
+++ b/pkgs/by-name/se/send/package.nix
@@ -15,17 +15,17 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "send";
-  version = "3.5.0";
+  version = "3.5.1";
 
   src = fetchFromGitLab {
     owner = "timvisee";
     repo = "send";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zdCyCAr7Ex983OzUwl+YTZSfopZRdpNLUISOlag5PuQ=";
+    hash = "sha256-fAvhivzjjE8Jxu5o8AaqvyUzJbguWkGcLv5qvVkFFug=";
   };
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-zYRl/8kMMiI6D2TARvqK6ebYBzICJFCgw3HaM8pPUcs=";
+  npmDepsHash = "sha256-mbHBXYkr3cZo0V60ixemNccPp8FAHlzrT+SXvmwykRY=";
 
   nativeBuildInputs = [
     esbuild
