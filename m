From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fake-nss: add license
Date: Fri, 11 Sep 2026 02:10:37 +0000
Message-ID: <562081.patch.ff126ad0b966@nixpkgs.nixlore.dev>
In-Reply-To: <562081@nixpkgs.nixlore.dev>
References: <562081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562081/commits/ff126ad0b966fd625d742edb1c0a5c9d6eb292c4
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fakeNss/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fa/fakeNss/package.nix b/pkgs/by-name/fa/fakeNss/package.nix
index 346f683c7273..1b5fe1c4e36c 100644
--- a/pkgs/by-name/fa/fakeNss/package.nix
+++ b/pkgs/by-name/fa/fakeNss/package.nix
@@ -30,4 +30,5 @@ symlinkJoin {
       mkdir -p $out/var/empty
     '')
   ];
+  meta.license = lib.licenses.mit;
 }
