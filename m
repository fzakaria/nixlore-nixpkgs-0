From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] iperf2: fix homepage
Date: Mon, 30 Nov 2026 04:52:21 +0000
Message-ID: <595380.patch.65030d27413d@nixpkgs.nixlore.dev>
In-Reply-To: <595380@nixpkgs.nixlore.dev>
References: <595380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595380/commits/65030d27413de16fd4b0d7af84efd8a40f54e5ef
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
Assisted-by: GLM 5.3 (review)
---
 pkgs/by-name/ip/iperf2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/iperf2/package.nix b/pkgs/by-name/ip/iperf2/package.nix
index dadcbb2cd6ee..766f3b3dc1ba 100644
--- a/pkgs/by-name/ip/iperf2/package.nix
+++ b/pkgs/by-name/ip/iperf2/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    homepage = "https://sourceforge.net/projects/iperf/";
+    homepage = "https://sourceforge.net/projects/iperf2/";
     description = "Tool to measure IP bandwidth using UDP or TCP";
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
