From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqldef: 3.11.30 -> 3.11.31
Date: Sat, 28 Nov 2026 23:35:29 +0000
Message-ID: <594786.patch.1ab9e4a6f3d8@nixpkgs.nixlore.dev>
In-Reply-To: <594786@nixpkgs.nixlore.dev>
References: <594786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594786/commits/1ab9e4a6f3d8474d25b44493e6410960bd8dcb06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqldef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqldef/package.nix b/pkgs/by-name/sq/sqldef/package.nix
index f151e533d93b..13aba1e9b3a5 100644
--- a/pkgs/by-name/sq/sqldef/package.nix
+++ b/pkgs/by-name/sq/sqldef/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sqldef";
-  version = "3.11.30";
+  version = "3.11.31";
 
   src = fetchFromGitHub {
     owner = "sqldef";
     repo = "sqldef";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jTIo9lZgCCZhoGU+HofovXSKUPlrehvLnboa4abU/8s=";
+    hash = "sha256-1tXjplSH+/bge6CnV1y0PSM6cHr7uRYcf9SCXJt2RTA=";
   };
 
   proxyVendor = true;
