From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bfetch: fix version
Date: Tue, 14 Jul 2026 16:42:27 +0000
Message-ID: <541865.patch.ed0971ca1df2@nixpkgs.nixlore.dev>
In-Reply-To: <541865@nixpkgs.nixlore.dev>
References: <541865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541865/commits/ed0971ca1df2df2141633ddbecff8e01396a9e53
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bf/bfetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bf/bfetch/package.nix b/pkgs/by-name/bf/bfetch/package.nix
index 27e52cdf554a..c8e8ee8c873e 100644
--- a/pkgs/by-name/bf/bfetch/package.nix
+++ b/pkgs/by-name/bf/bfetch/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "bfetch";
-  version = "unstable-2021-05-21";
+  version = "1.0.1-unstable-2021-05-21";
 
   src = fetchFromGitHub {
     owner = "NNBnh";
