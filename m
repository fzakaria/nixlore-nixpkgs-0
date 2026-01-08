From: "fmotzet" <felix.motzet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] awww add alias from swww
Date: Thu, 08 Jan 2026 11:55:03 +0000
Message-ID: <478051.patch.5aa903e2b53b@nixpkgs.nixlore.dev>
In-Reply-To: <478051@nixpkgs.nixlore.dev>
References: <478051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478051/commits/5aa903e2b53bfb657dfc23642124db14db137c6c
X-GitHub-Login: fmotzet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awww/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awww/package.nix b/pkgs/by-name/aw/awww/package.nix
index e42df34d85f8..de4e31908c37 100644
--- a/pkgs/by-name/aw/awww/package.nix
+++ b/pkgs/by-name/aw/awww/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland-scanner
   ];
 
-  doCheck = false; 
+  doCheck = false; # Integration tests do not work in sandbox environment
 
   nativeBuildInputs = [
     pkg-config
