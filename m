From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] libgnunetchat: use pname instead of name
Date: Mon, 19 Jan 2026 17:45:46 +0000
Message-ID: <481714.patch.2c628aeb9bc9@nixpkgs.nixlore.dev>
In-Reply-To: <481714@nixpkgs.nixlore.dev>
References: <481714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481714/commits/2c628aeb9bc9d520c65bf08dafe76db19053bf86
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgnunetchat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libgnunetchat/package.nix b/pkgs/by-name/li/libgnunetchat/package.nix
index 01b94d9b6719..b95abd3d415a 100644
--- a/pkgs/by-name/li/libgnunetchat/package.nix
+++ b/pkgs/by-name/li/libgnunetchat/package.nix
@@ -15,7 +15,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "libgnunetchat";
+  pname = "libgnunetchat";
   version = "0.6.0";
 
   src = fetchgit {
