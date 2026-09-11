From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icon-conv-tools: add license
Date: Fri, 11 Sep 2026 02:43:24 +0000
Message-ID: <562095.patch.a29f5a9511a2@nixpkgs.nixlore.dev>
In-Reply-To: <562095@nixpkgs.nixlore.dev>
References: <562095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562095/commits/a29f5a9511a2a38fbee4f9c000a33b191f3ead64
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iconConvTools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ic/iconConvTools/package.nix b/pkgs/by-name/ic/iconConvTools/package.nix
index 820008e10be4..6999fefc3e99 100644
--- a/pkgs/by-name/ic/iconConvTools/package.nix
+++ b/pkgs/by-name/ic/iconConvTools/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation {
     description = "Tools for icon conversion specific to nix package manager";
     maintainers = with lib.maintainers; [ jraygauthier ];
     platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
   };
 }
