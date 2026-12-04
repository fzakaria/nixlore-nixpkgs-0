From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhx: 5.6 -> 5.7
Date: Fri, 04 Dec 2026 10:02:18 +0000
Message-ID: <597445.patch.95f1e1d561f1@nixpkgs.nixlore.dev>
In-Reply-To: <597445@nixpkgs.nixlore.dev>
References: <597445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597445/commits/95f1e1d561f1c0b6c56135d4d9dcc06355c3eb95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhx/package.nix b/pkgs/by-name/li/libhx/package.nix
index 24abbf4facf9..3a1f9cd43abc 100644
--- a/pkgs/by-name/li/libhx/package.nix
+++ b/pkgs/by-name/li/libhx/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhx";
-  version = "5.6";
+  version = "5.7";
 
   src = fetchFromCodeberg {
     tag = "v${finalAttrs.version}";
     owner = "jengelh";
     repo = "libhx";
-    hash = "sha256-vFT19+gXf8lQVR7sqtwz/OKWCCWy9ab0aLn5ylKvwdI=";
+    hash = "sha256-F3uRbM5MHZscA0bQWZ3TzidTVjXoKaaR+7lqnbnsDiU=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
