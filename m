From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncps: 0.5.1 -> 0.5.2
Date: Fri, 02 Jan 2026 05:11:38 +0000
Message-ID: <476125.patch.7660ed4a7c7f@nixpkgs.nixlore.dev>
In-Reply-To: <476125@nixpkgs.nixlore.dev>
References: <476125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476125/commits/7660ed4a7c7f3fc9f118ebf7ca0f125caeff3286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index bcb76f454105..3822e983512d 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -100,13 +100,13 @@ let
 
   finalAttrs = {
     pname = "ncps";
-    version = "0.5.1";
+    version = "0.5.2";
 
     src = fetchFromGitHub {
       owner = "kalbasit";
       repo = "ncps";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-dPCzfy29wjRL5eXaueM8qLtKMmsNcwTqtSDBNOJ4NMc=";
+      hash = "sha256-uGghoADkD2eJYZwt8QSiVzw68dRDLI+OxMa1VAQhBKQ=";
     };
 
     ldflags = [
