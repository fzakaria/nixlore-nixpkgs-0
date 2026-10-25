From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark: 1.14.2 -> 1.17.2
Date: Sun, 25 Oct 2026 10:02:12 +0000
Message-ID: <578730.patch.82a90bffabfe@nixpkgs.nixlore.dev>
In-Reply-To: <578730@nixpkgs.nixlore.dev>
References: <578730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578730/commits/82a90bffabfe7865cb0d600b0215ba2cb06e864f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/package.nix b/pkgs/by-name/bu/bulwark/package.nix
index 535a50344026..e96604234454 100644
--- a/pkgs/by-name/bu/bulwark/package.nix
+++ b/pkgs/by-name/bu/bulwark/package.nix
@@ -10,13 +10,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "bulwark";
-  version = "1.14.2";
+  version = "1.17.2";
 
   src = fetchFromGitHub {
     owner = "bulwarkmail";
     repo = "webmail";
     tag = finalAttrs.version;
-    hash = "sha256-fVYFas6YWt3IEXPFodduTLDk4jtGUaZpgSGXP7yUZcQ=";
+    hash = "sha256-kgu+XoJZy7YG/erAnHP0dZYsFqMC+Cfy4wpMl6eEH7c=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -24,7 +24,7 @@ buildNpmPackage (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  npmDepsHash = "sha256-0a/41q/e7h6FdBSJKhVPBHxEFsUdPLaA4yIpptBeQIU=";
+  npmDepsHash = "sha256-Ke7Ey+PO086utG6YMGdQmSDWPJc4sKkOviFAixuQZPw=";
 
   strictDeps = true;
 
