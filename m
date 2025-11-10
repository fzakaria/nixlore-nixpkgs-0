From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaacs: change platforms from linux to unix
Date: Mon, 10 Nov 2025 14:19:07 +0000
Message-ID: <460357.patch.1c7da73a35cf@nixpkgs.nixlore.dev>
In-Reply-To: <460357@nixpkgs.nixlore.dev>
References: <460357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460357/commits/1c7da73a35cf2f11e563cb7e13a22678303abee0
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libaacs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libaacs/package.nix b/pkgs/by-name/li/libaacs/package.nix
index 01eacc918a74..f9bc443d8320 100644
--- a/pkgs/by-name/li/libaacs/package.nix
+++ b/pkgs/by-name/li/libaacs/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation rec {
     mainProgram = "aacs_info";
     license = licenses.lgpl21;
     maintainers = [ ];
-    platforms = with platforms; linux;
+    platforms = with platforms; unix;
   };
 }
