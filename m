From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcm: 202502 -> 202509
Date: Fri, 12 Sep 2025 17:25:10 +0000
Message-ID: <442422.patch.92965b451c0c@nixpkgs.nixlore.dev>
In-Reply-To: <442422@nixpkgs.nixlore.dev>
References: <442422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442422/commits/92965b451c0c26d0fca0dcb256a054bf800f9485
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcm/package.nix b/pkgs/by-name/pc/pcm/package.nix
index ebad295b48c6..e5cabe5e0558 100644
--- a/pkgs/by-name/pc/pcm/package.nix
+++ b/pkgs/by-name/pc/pcm/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pcm";
-  version = "202502";
+  version = "202509";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "pcm";
     rev = version;
-    hash = "sha256-U6V3LX+JlVL9MRFBP3xpYwPQ6Y7pnJ4F/7dpKG3Eyuw=";
+    hash = "sha256-RIpyh4JN1/ePoSLQPyB3pgx6ifBcpJK+1d9YQcGZed4=";
   };
 
   nativeBuildInputs = [ cmake ];
