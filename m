From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] iperf2: fix license
Date: Mon, 30 Nov 2026 04:52:23 +0000
Message-ID: <595380.patch.d359235a6ad3@nixpkgs.nixlore.dev>
In-Reply-To: <595380@nixpkgs.nixlore.dev>
References: <595380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595380/commits/d359235a6ad3e127c2c96969bca1f261a0f3dec2
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ip/iperf2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/iperf2/package.nix b/pkgs/by-name/ip/iperf2/package.nix
index 91800b63b3e9..e2b1a6b40c07 100644
--- a/pkgs/by-name/ip/iperf2/package.nix
+++ b/pkgs/by-name/ip/iperf2/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sourceforge.net/projects/iperf2/";
     description = "Tool to measure IP bandwidth using UDP or TCP";
     platforms = lib.platforms.unix;
-    license = lib.licenses.mit;
+    license = lib.licenses.ncsa;
     mainProgram = "iperf2";
     maintainers = with lib.maintainers; [ randomizedcoder ];
 
