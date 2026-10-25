From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pingtunnel: enable darwin support
Date: Sun, 25 Oct 2026 06:48:34 +0000
Message-ID: <578646.patch.996294d188b2@nixpkgs.nixlore.dev>
In-Reply-To: <578646@nixpkgs.nixlore.dev>
References: <578646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578646/commits/996294d188b2d48df169a39fb880f01fe8f2d220
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingtunnel/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pingtunnel/package.nix b/pkgs/by-name/pi/pingtunnel/package.nix
index 8fc4b49e6c64..d11dc2d37398 100644
--- a/pkgs/by-name/pi/pingtunnel/package.nix
+++ b/pkgs/by-name/pi/pingtunnel/package.nix
@@ -30,6 +30,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = [ "-v" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tool that send TCP/UDP traffic over ICMP";
     homepage = "https://github.com/esrrhs/pingtunnel";
