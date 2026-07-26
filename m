From: "Apollo-sudo767" <fireshifter767@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] joplin-server: init at 3.7.1
Date: Sun, 26 Jul 2026 17:29:25 +0000
Message-ID: <546014.patch.87902a32651d@nixpkgs.nixlore.dev>
In-Reply-To: <546014@nixpkgs.nixlore.dev>
References: <546014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546014/commits/87902a32651d2fad0fe4de2a21ff094b847a1acc
X-GitHub-Login: Apollo-sudo767
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jo/joplin-server/package.nix b/pkgs/by-name/jo/joplin-server/package.nix
index 98ff9c85785e..2d2013c5ce13 100644
--- a/pkgs/by-name/jo/joplin-server/package.nix
+++ b/pkgs/by-name/jo/joplin-server/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation {
   __structuredAttrs = true;
   pname = "joplin-server";
   inherit version;
+  strictDeps = true;
 
   nativeBuildInputs = [
     gnutar
