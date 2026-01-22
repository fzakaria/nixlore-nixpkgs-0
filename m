From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qimgv: add support for more image formats
Date: Thu, 22 Jan 2026 22:55:15 +0000
Message-ID: <482836.patch.d3aded10917c@nixpkgs.nixlore.dev>
In-Reply-To: <482836@nixpkgs.nixlore.dev>
References: <482836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482836/commits/d3aded10917c9742b9ba04587c33e0a3a69f1479
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qimgv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qi/qimgv/package.nix b/pkgs/by-name/qi/qimgv/package.nix
index 090fe30e92e1..aa1fcb7963fb 100644
--- a/pkgs/by-name/qi/qimgv/package.nix
+++ b/pkgs/by-name/qi/qimgv/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation {
     kdePackages.qtimageformats
     kdePackages.qtsvg
     kdePackages.qttools
+    kdePackages.kimageformats
   ];
 
   postPatch = ''
