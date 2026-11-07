From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcptrack: suppress unused-but-set-variable warning
Date: Sat, 07 Nov 2026 17:40:18 +0000
Message-ID: <584598.patch.0b4fc3ebf7d0@nixpkgs.nixlore.dev>
In-Reply-To: <584598@nixpkgs.nixlore.dev>
References: <584598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584598/commits/0b4fc3ebf7d0e4448f147ce6ddaedaf8642912eb
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcptrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcptrack/package.nix b/pkgs/by-name/tc/tcptrack/package.nix
index c48e4c494b87..55b1b2201fa3 100644
--- a/pkgs/by-name/tc/tcptrack/package.nix
+++ b/pkgs/by-name/tc/tcptrack/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpcap
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=cpp";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=cpp -Wno-error=unused-but-set-variable";
 
   meta = {
     inherit (finalAttrs.src.meta) homepage;
