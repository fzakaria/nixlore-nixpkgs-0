From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libndctl: 83 -> 85
Date: Sun, 15 Mar 2026 04:23:50 +0000
Message-ID: <499986.patch.6fa92cff44f3@nixpkgs.nixlore.dev>
In-Reply-To: <499986@nixpkgs.nixlore.dev>
References: <499986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499986/commits/6fa92cff44f3f436ff67137ce710081da08942b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libndctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libndctl/package.nix b/pkgs/by-name/li/libndctl/package.nix
index 8c5d570d810a..6df2f4f6d487 100644
--- a/pkgs/by-name/li/libndctl/package.nix
+++ b/pkgs/by-name/li/libndctl/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libndctl";
-  version = "83";
+  version = "85";
 
   src = fetchFromGitHub {
     owner = "pmem";
     repo = "ndctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xhTZyRAQNomVyHCPUBwmM0Uuu1sMngTIJm8MF0gnRLk=";
+    hash = "sha256-CSTGHhRurJlgDfzv03yp9wbj/P330hVW6vsesSrF1TE=";
   };
 
   patches = lib.optionals (!stdenv.hostPlatform.isGnu) [
