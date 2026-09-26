From: "Uluc Sengil" <uluc.sengil@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngn-k: Mark available on darwin
Date: Sat, 26 Sep 2026 08:31:49 +0000
Message-ID: <567092.patch.f85b710fc4ca@nixpkgs.nixlore.dev>
In-Reply-To: <567092@nixpkgs.nixlore.dev>
References: <567092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567092/commits/f85b710fc4ca2a14fbd09a4b7df367d4fe2c1c95
X-GitHub-Login: ulucs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngn-k/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index 92ab2e867624..4ecb446c3077 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation {
     homepage = "https://codeberg.org/ngn/k";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.sternenseemann ];
-    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.darwin;
   };
 }
