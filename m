From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra-ant-logger: mark unfree due to no license
Date: Fri, 11 Sep 2026 02:40:57 +0000
Message-ID: <562094.patch.9cd0d0201811@nixpkgs.nixlore.dev>
In-Reply-To: <562094@nixpkgs.nixlore.dev>
References: <562094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562094/commits/9cd0d020181167194787a055b0abab717cc08e0f
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-ant-logger/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hydra-ant-logger/package.nix b/pkgs/by-name/hy/hydra-ant-logger/package.nix
index 2e643dc3a971..b870016b0b66 100644
--- a/pkgs/by-name/hy/hydra-ant-logger/package.nix
+++ b/pkgs/by-name/hy/hydra-ant-logger/package.nix
@@ -40,5 +40,6 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://github.com/NixOS/hydra-ant-logger";
     platforms = lib.platforms.unix;
+    license = lib.licenses.unfree;
   };
 }
