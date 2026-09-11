From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coq-kernel: add license to wrapper
Date: Fri, 11 Sep 2026 03:39:13 +0000
Message-ID: <562117.patch.e535c3e9cef4@nixpkgs.nixlore.dev>
In-Reply-To: <562117@nixpkgs.nixlore.dev>
References: <562117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562117/commits/e535c3e9cef41ee61ade2c368b3516dbd733e181
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coq-kernel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/coq-kernel/package.nix b/pkgs/by-name/co/coq-kernel/package.nix
index cd9966c52fd6..5ebbcd9c8182 100644
--- a/pkgs/by-name/co/coq-kernel/package.nix
+++ b/pkgs/by-name/co/coq-kernel/package.nix
@@ -53,6 +53,7 @@ let
       {
         nativeBuildInputs = [ makeWrapper ];
         inherit (coq-jupyter) pname version;
+        meta.license = coq-jupyter.meta.license;
       }
       ''
         mkdir -p $out/bin
