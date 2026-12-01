From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runs-on-cli: 3.6.2 -> 3.7.0
Date: Tue, 01 Dec 2026 02:51:02 +0000
Message-ID: <595918.patch.92099c3f9391@nixpkgs.nixlore.dev>
In-Reply-To: <595918@nixpkgs.nixlore.dev>
References: <595918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595918/commits/92099c3f93910865c017406147b88db3e7e98db8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runs-on-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runs-on-cli/package.nix b/pkgs/by-name/ru/runs-on-cli/package.nix
index a28d98316902..4827ac3bccc0 100644
--- a/pkgs/by-name/ru/runs-on-cli/package.nix
+++ b/pkgs/by-name/ru/runs-on-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "runs-on-cli";
-  version = "3.6.2";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "runs-on";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mxAm2zAO7voX9gPuIcFrnk4PC5tNFeOUzW+dp8Z8c74=";
+    hash = "sha256-yDp191Jm0VVSypQunraPkt+DT6eNZmDk1+1iz2kkguI=";
   };
 
   __structuredAttrs = true;
