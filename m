From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcm: 202509 -> 202604
Date: Fri, 10 Apr 2026 13:26:54 +0000
Message-ID: <508614.patch.93e2d702a35f@nixpkgs.nixlore.dev>
In-Reply-To: <508614@nixpkgs.nixlore.dev>
References: <508614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508614/commits/93e2d702a35f1f254b03608a139f4fd81b718a49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcm/package.nix b/pkgs/by-name/pc/pcm/package.nix
index c6df46483e45..dac98e54b648 100644
--- a/pkgs/by-name/pc/pcm/package.nix
+++ b/pkgs/by-name/pc/pcm/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcm";
-  version = "202509";
+  version = "202604";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "pcm";
     rev = finalAttrs.version;
-    hash = "sha256-RIpyh4JN1/ePoSLQPyB3pgx6ifBcpJK+1d9YQcGZed4=";
+    hash = "sha256-TWE/5rsCCfoKDAy9i9YDRiUXVnqAX7I08Oq6QgCbzaY=";
   };
 
   nativeBuildInputs = [ cmake ];
