From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] syshud: 0-unstable-2026-05-26 -> 0-unstable-2026-05-28
Date: Thu, 28 May 2026 18:09:07 +0000
Message-ID: <525286.patch.e7785649b782@nixpkgs.nixlore.dev>
In-Reply-To: <525286@nixpkgs.nixlore.dev>
References: <525286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525286/commits/e7785649b7822328293d88cdc8b3e0816cf99ff1
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syshud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syshud/package.nix b/pkgs/by-name/sy/syshud/package.nix
index a7f862831a43..270ea691bc23 100644
--- a/pkgs/by-name/sy/syshud/package.nix
+++ b/pkgs/by-name/sy/syshud/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "syshud";
-  version = "0-unstable-2026-05-26";
+  version = "0-unstable-2026-05-28";
 
   src = fetchFromGitHub {
     owner = "System64fumo";
     repo = "syshud";
-    rev = "4b5957bc95172268ba390e435be8916c4d1e7238";
-    hash = "sha256-j2fCi1dgb9w2Hu9pVXUemcIyuX+Rn5wYEfID6qYEPm4=";
+    rev = "4d0c4775fe38a14bd68fc654f8cc4ad624eed92a";
+    hash = "sha256-3DqBg3RUaEJCG5o/pt2B/+m/8X+Ifu9uHLJpjzLo9t8=";
   };
 
   postPatch = ''
