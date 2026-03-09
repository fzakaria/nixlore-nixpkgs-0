From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lavalink: 4.2.0 -> 4.2.2
Date: Mon, 09 Mar 2026 07:14:36 +0000
Message-ID: <498148.patch.2421b741afb0@nixpkgs.nixlore.dev>
In-Reply-To: <498148@nixpkgs.nixlore.dev>
References: <498148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498148/commits/2421b741afb074ee535328f4b1b4e5bd6cbc2b52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavalink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lavalink/package.nix b/pkgs/by-name/la/lavalink/package.nix
index 61d4ce51e9b6..343001cad885 100644
--- a/pkgs/by-name/la/lavalink/package.nix
+++ b/pkgs/by-name/la/lavalink/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lavalink";
-  version = "4.2.0";
+  version = "4.2.2";
 
   src = fetchurl {
     url = "https://github.com/lavalink-devs/Lavalink/releases/download/${finalAttrs.version}/Lavalink.jar";
-    hash = "sha256-abV9/Iq4zAsQY3gpqtF7UYre5M8eBAiJM5BvNrOeHWk=";
+    hash = "sha256-jLgB5ZEHLDaJ+v1xzPVxqVpOrTzDXfwEXhV9dj2JEZo=";
   };
 
   nativeBuildInputs = [
