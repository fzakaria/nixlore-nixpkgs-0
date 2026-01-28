From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshutdown: 0-unstable-2026-01-11 -> 0-unstable-2026-01-27
Date: Wed, 28 Jan 2026 12:38:52 +0000
Message-ID: <484716.patch.9e41c6f1ba5c@nixpkgs.nixlore.dev>
In-Reply-To: <484716@nixpkgs.nixlore.dev>
References: <484716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484716/commits/9e41c6f1ba5cc9071e2d2d9d9875407fa1aacf88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprshutdown/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
index 8f3bb9df54ea..92fd6d6ae4f0 100644
--- a/pkgs/by-name/hy/hyprshutdown/package.nix
+++ b/pkgs/by-name/hy/hyprshutdown/package.nix
@@ -18,13 +18,13 @@
 
 gcc15Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprshutdown";
-  version = "0-unstable-2026-01-11";
+  version = "0-unstable-2026-01-27";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprshutdown";
-    rev = "0c9cec7809a715c5c9a99a585db0b596bfb96a59";
-    hash = "sha256-JMpLic41Jw6kDXXMtj6tEYUMu3QQ0Sg/M8EBxmAwapU=";
+    rev = "9f18be9c4e1a484c65b22dd53280815dc79a5a56";
+    hash = "sha256-dp5lyZzKsjdqJLfwr0S4ILets8eu1kLfBB2y/LxspsU=";
   };
 
   nativeBuildInputs = [
