From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] payme: 1.3.1 -> 1.5.1
Date: Sat, 21 Nov 2026 13:36:21 +0000
Message-ID: <591312.patch.e7afea5e1857@nixpkgs.nixlore.dev>
In-Reply-To: <591312@nixpkgs.nixlore.dev>
References: <591312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591312/commits/e7afea5e18576f25f45e9a3eaafe1b34e079a81d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/payme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/payme/package.nix b/pkgs/by-name/pa/payme/package.nix
index 85aad7d9b2a7..b830954b82e9 100644
--- a/pkgs/by-name/pa/payme/package.nix
+++ b/pkgs/by-name/pa/payme/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "payme";
-  version = "1.3.1";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
     repo = "payme";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-w4/77Q0w+eYG5f2MnJsR1REwdUpNApiYVKl9/gaktDc=";
+    hash = "sha256-OZQ6M2xa9kRx+bgtU0hNKz1U75fSfnttfFUv2y+20Ec=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
