From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] qlcplus: set meta.mainProgram
Date: Sat, 17 Oct 2026 08:31:10 +0000
Message-ID: <575180.patch.0e6561048890@nixpkgs.nixlore.dev>
In-Reply-To: <575180@nixpkgs.nixlore.dev>
References: <575180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575180/commits/0e6561048890df6956f43f2fa705f22b92fb24d5
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlcplus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
index eb9eb03cb672..5768d7a7fc74 100644
--- a/pkgs/by-name/ql/qlcplus/package.nix
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -104,5 +104,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
     homepage = "https://www.qlcplus.org/";
+    mainProgram = "qlcplus5";
   };
 }
