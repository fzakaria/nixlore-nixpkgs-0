From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libpostal: add mitya57 as maintainer
Date: Thu, 04 Dec 2025 16:43:34 +0000
Message-ID: <467868.patch.1e4f6e1aabcc@nixpkgs.nixlore.dev>
In-Reply-To: <467868@nixpkgs.nixlore.dev>
References: <467868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467868/commits/1e4f6e1aabccdba01d98d6dc15903312d52ee8bf
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpostal/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpostal/package.nix b/pkgs/by-name/li/libpostal/package.nix
index 5b89c8564d7d..af396b9a738c 100644
--- a/pkgs/by-name/li/libpostal/package.nix
+++ b/pkgs/by-name/li/libpostal/package.nix
@@ -61,7 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C library for parsing/normalizing street addresses around the world. Powered by statistical NLP and open geo data";
     homepage = "https://github.com/openvenues/libpostal";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.Thra11 ];
+    maintainers = with lib.maintainers; [
+      Thra11
+      mitya57
+    ];
     mainProgram = "libpostal_data";
     platforms = lib.platforms.unix;
   };
