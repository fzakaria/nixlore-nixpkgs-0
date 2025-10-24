From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yaml-cpp_0_3: mark as broken on darwin
Date: Fri, 24 Oct 2025 18:39:41 +0000
Message-ID: <455325.patch.436521603932@nixpkgs.nixlore.dev>
In-Reply-To: <455325@nixpkgs.nixlore.dev>
References: <455325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455325/commits/43652160393291c01fbcafe968fd582a0cbc9c04
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-cpp_0_3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ya/yaml-cpp_0_3/package.nix b/pkgs/by-name/ya/yaml-cpp_0_3/package.nix
index f2a710c5cdbb..c31694c9eb99 100644
--- a/pkgs/by-name/ya/yaml-cpp_0_3/package.nix
+++ b/pkgs/by-name/ya/yaml-cpp_0_3/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/jbeder/yaml-cpp";
     license = licenses.mit;
     platforms = platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with maintainers; [ iedame ];
   };
 }
