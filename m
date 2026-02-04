From: "Thore Sommer" <thore.sommer@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spdk: set THS-on as maintainer
Date: Wed, 04 Feb 2026 08:37:57 +0000
Message-ID: <486858.patch.0d1e202c5189@nixpkgs.nixlore.dev>
In-Reply-To: <486858@nixpkgs.nixlore.dev>
References: <486858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486858/commits/0d1e202c518931709cb89351220ea0aadfdbdd85
X-GitHub-Login: THS-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spdk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spdk/package.nix b/pkgs/by-name/sp/spdk/package.nix
index 5abb95b9fa1f..037ccbe686d2 100644
--- a/pkgs/by-name/sp/spdk/package.nix
+++ b/pkgs/by-name/sp/spdk/package.nix
@@ -146,6 +146,6 @@ stdenv.mkDerivation rec {
     homepage = "https://spdk.io/";
     license = lib.licenses.bsd3;
     platforms = [ "x86_64-linux" ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ths-on ];
   };
 }
