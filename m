From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webtunnel: 0.0.5 -> 0.0.7
Date: Wed, 07 Oct 2026 12:39:36 +0000
Message-ID: <571303.patch.7dfa67a554cb@nixpkgs.nixlore.dev>
In-Reply-To: <571303@nixpkgs.nixlore.dev>
References: <571303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571303/commits/7dfa67a554cb01ec6c2e05a7ac6d0e6c13b25f79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webtunnel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webtunnel/package.nix b/pkgs/by-name/we/webtunnel/package.nix
index bc8de978ee66..294acb86178c 100644
--- a/pkgs/by-name/we/webtunnel/package.nix
+++ b/pkgs/by-name/we/webtunnel/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "webtunnel";
-  version = "0.0.5";
+  version = "0.0.7";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "anti-censorship/pluggable-transports";
     repo = "webtunnel";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9dXlkIkCERy/eFsVrAfBkbjU6aEeJLGmlLjLuXTwAs8=";
+    hash = "sha256-m++vVtUGwkprCMwEeRgHSww4rXGfozv62x9uZQ9pDWo=";
   };
 
-  vendorHash = "sha256-3AAPySLAoMimXUOiy8Ctl+ghG5q+3dWRNGXHpl9nfG0=";
+  vendorHash = "sha256-mVvs1p63tQG7+s/5Hg4tcpCmNo/B8U5ArKqeuec5Mc4=";
 
   meta = {
     description = "Pluggable Transport based on HTTP Upgrade(HTTPT)";
