From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitter: 0-unstable-2026-01-29 -> 0-unstable-2026-04-16
Date: Thu, 12 Feb 2026 09:57:01 +0000
Message-ID: <489745.patch.36a9d4efb2c2@nixpkgs.nixlore.dev>
In-Reply-To: <489745@nixpkgs.nixlore.dev>
References: <489745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489745/commits/36a9d4efb2c2dcd61582e954acd551f6cb38fbdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index 91fb44d61a3e..d9ea958247d5 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -10,13 +10,13 @@
 buildNimPackage (
   finalAttrs: prevAttrs: {
     pname = "nitter";
-    version = "0-unstable-2026-01-29";
+    version = "0-unstable-2026-04-16";
 
     src = fetchFromGitHub {
       owner = "zedeus";
       repo = "nitter";
-      rev = "a45227b8835719dfb443600052d69374db8b515c";
-      hash = "sha256-e6u+CBdOoxLnxC4L1vE7XFr7YlXQ379Ow+khohSXNpg=";
+      rev = "74f5ff8accc0faace7c0955a4be03b3ad159609b";
+      hash = "sha256-qSrQICQND+9LqNvuFx6VjCdcl3FZZWbhjuxjgfPB3Ss=";
     };
 
     lockFile = ./lock.json;
