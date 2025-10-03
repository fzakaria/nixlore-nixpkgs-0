From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fallout-ce: add maintainer iedame
Date: Fri, 03 Oct 2025 13:57:14 +0000
Message-ID: <448244.patch.6e00b978ba9e@nixpkgs.nixlore.dev>
In-Reply-To: <448244@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244/commits/6e00b978ba9e59e5a84b39ab932bcfb3fb4126c8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fallout-ce/build.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fallout-ce/build.nix b/pkgs/by-name/fa/fallout-ce/build.nix
index 91792a613d8d..4d1de515ac5a 100644
--- a/pkgs/by-name/fa/fallout-ce/build.nix
+++ b/pkgs/by-name/fa/fallout-ce/build.nix
@@ -80,7 +80,10 @@ stdenv.mkDerivation {
     with lib;
     {
       license = licenses.sustainableUse;
-      maintainers = with maintainers; [ hughobrien ];
+      maintainers = with maintainers; [
+        hughobrien
+        iedame
+      ];
       platforms = platforms.linux;
     }
     // extraMeta;
