From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reproxy: 1.7.0 -> 1.7.1
Date: Thu, 20 Aug 2026 04:42:52 +0000
Message-ID: <554590.patch.0a1b69965e33@nixpkgs.nixlore.dev>
In-Reply-To: <554590@nixpkgs.nixlore.dev>
References: <554590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554590/commits/0a1b69965e33b6e33e8c8b8f8f586dbea3897d27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
index 404a75ea7903..24290988a39b 100644
--- a/pkgs/by-name/re/reproxy/package.nix
+++ b/pkgs/by-name/re/reproxy/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "reproxy";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "umputun";
     repo = "reproxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dxQWuONVYidNtppLd5S1tBEPXM64JdnAhdFWzOsaG6U=";
+    hash = "sha256-BTXe6xdEjeTQmKNcQ3g+bB7gU0tEvQQibLFBml4nBwg=";
   };
 
   vendorHash = null;
