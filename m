From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdio: adopt
Date: Thu, 10 Dec 2026 22:07:59 +0000
Message-ID: <600521.patch.7ddda6c30e27@nixpkgs.nixlore.dev>
In-Reply-To: <600521@nixpkgs.nixlore.dev>
References: <600521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600521/commits/7ddda6c30e2746790cfca1aaac16da59ccc9d7a3
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdio/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index 0585350e0582..964c341e519d 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -101,6 +101,9 @@ stdenv.mkDerivation (finalAttrs: {
       programs such as an audio CD player and an extractor.
     '';
     homepage = "https://www.gnu.org/software/libcdio/";
+    maintainers = [
+      lib.maintainers.juliusfreudenberger
+    ];
     license = lib.licenses.gpl2Plus;
     pkgConfigModules = [
       "libcdio"
