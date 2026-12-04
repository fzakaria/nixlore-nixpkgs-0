From: "lillecarl" <git@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libredirect: add license
Date: Fri, 04 Dec 2026 16:32:34 +0000
Message-ID: <597558.patch.8e44f0fd8bbf@nixpkgs.nixlore.dev>
In-Reply-To: <597558@nixpkgs.nixlore.dev>
References: <597558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597558/commits/8e44f0fd8bbf75d0691ed50463929b13bf7f5d8f
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libredirect's source lives in nixpkgs, which is MIT, but its meta named no
license. Only meta changes; no rebuilds.
---
 pkgs/by-name/li/libredirect/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libredirect/package.nix b/pkgs/by-name/li/libredirect/package.nix
index a8102b2861d9..841bdef4a7cf 100644
--- a/pkgs/by-name/li/libredirect/package.nix
+++ b/pkgs/by-name/li/libredirect/package.nix
@@ -130,6 +130,7 @@ else
 
     meta = {
       platforms = lib.platforms.unix;
+      license = lib.licenses.mit;
       description = "LD_PRELOAD library to intercept and rewrite the paths in glibc calls";
       longDescription = ''
         libredirect is an LD_PRELOAD library to intercept and rewrite the paths in
