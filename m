From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] please-cli: 0.4.4 -> 0.5.0
Date: Tue, 10 Nov 2026 14:20:25 +0000
Message-ID: <586135.patch.9260a0e72c68@nixpkgs.nixlore.dev>
In-Reply-To: <586135@nixpkgs.nixlore.dev>
References: <586135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586135/commits/9260a0e72c685ae6b00e6b966d6c8efdf38ba1eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/please-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/please-cli/package.nix b/pkgs/by-name/pl/please-cli/package.nix
index b982b20bc9a9..717795f69dd1 100644
--- a/pkgs/by-name/pl/please-cli/package.nix
+++ b/pkgs/by-name/pl/please-cli/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "please-cli";
-  version = "0.4.4";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "TNG";
     repo = "please-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3g1IeaLoslAuzdLfbg0Q450aPNsDOJqHmHxDRP+iwzo=";
+    hash = "sha256-QDC8514zYRj5Q9ey4Zai52HGBKGx/li6UqCbetn29iU=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
