From: "Daniel Minks" <danielminks1230@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prettier-java: add strictDeps = true and __structuredAttrs = true. Fixes lints NPV-164 and NPV-166.
Date: Thu, 21 May 2026 22:37:37 +0000
Message-ID: <522821.patch.3a1ddf308842@nixpkgs.nixlore.dev>
In-Reply-To: <522821@nixpkgs.nixlore.dev>
References: <522821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522821/commits/3a1ddf30884279b61b658fe5d4baebec0d535acd
X-GitHub-Login: minksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier-java/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/prettier-java/package.nix b/pkgs/by-name/pr/prettier-java/package.nix
index 20d3d997a5bd..472a6f35b671 100644
--- a/pkgs/by-name/pr/prettier-java/package.nix
+++ b/pkgs/by-name/pr/prettier-java/package.nix
@@ -21,6 +21,10 @@
       hash = "sha256-Sdd7nE1mgz05W6FF8BSTPbuhcJCnV/rGzrySJSLAT7w=";
     };
 
+    # NPV-164 and NPV-166
+    __structuredAttrs = true;
+    strictDeps = true;
+
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = finalAttrs.src + "/yarn.lock";
       hash = "sha256-Y3QCh9Dv17eROlZB7Fd8z0io7cbgHasBbK+IgrCCWkY=";
