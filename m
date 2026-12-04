From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libebml: enable strictDeps
Date: Fri, 04 Dec 2026 08:34:25 +0000
Message-ID: <597415.patch.db9f3675aecb@nixpkgs.nixlore.dev>
In-Reply-To: <597415@nixpkgs.nixlore.dev>
References: <597415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597415/commits/db9f3675aecb81adcc627dd2bfde389f08115e4b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libebml/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libebml/package.nix b/pkgs/by-name/li/libebml/package.nix
index f4ef5edf6771..a28859670d63 100644
--- a/pkgs/by-name/li/libebml/package.nix
+++ b/pkgs/by-name/li/libebml/package.nix
@@ -18,9 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-myXqGGFfL+CuaOwwNuSZC4+fgqcQNRzhWN0jrY3k5r8=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
+  ];
+
+  buildInputs = [
     utf8cpp
   ];
 
