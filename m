From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] please-cli: 0.4.3 -> 0.4.4
Date: Mon, 26 Oct 2026 19:44:23 +0000
Message-ID: <579366.patch.3fdd25bd79e4@nixpkgs.nixlore.dev>
In-Reply-To: <579366@nixpkgs.nixlore.dev>
References: <579366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579366/commits/3fdd25bd79e412506b6ecb2ed8e355afc4081000
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/please-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/please-cli/package.nix b/pkgs/by-name/pl/please-cli/package.nix
index dfaae64ce590..b982b20bc9a9 100644
--- a/pkgs/by-name/pl/please-cli/package.nix
+++ b/pkgs/by-name/pl/please-cli/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "please-cli";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "TNG";
     repo = "please-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Kpb36Fm49Cxr3PMlSoUfTNEMNmWFktgEoej1904DmEE=";
+    hash = "sha256-3g1IeaLoslAuzdLfbg0Q450aPNsDOJqHmHxDRP+iwzo=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
