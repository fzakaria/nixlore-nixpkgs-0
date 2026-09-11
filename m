From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2-python: add license to wrapper
Date: Fri, 11 Sep 2026 04:24:41 +0000
Message-ID: <562133.patch.c54af2d160fc@nixpkgs.nixlore.dev>
In-Reply-To: <562133@nixpkgs.nixlore.dev>
References: <562133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562133/commits/c54af2d160fcf03e1e12c57fffe68a1d18759643
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxml2Python/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libxml2Python/package.nix b/pkgs/by-name/li/libxml2Python/package.nix
index 9938a0376707..1ed58b9c36d5 100644
--- a/pkgs/by-name/li/libxml2Python/package.nix
+++ b/pkgs/by-name/li/libxml2Python/package.nix
@@ -24,4 +24,5 @@ buildEnv {
     mkdir "$out/nix-support"
     cp '${pythonLibxml2.dev}/nix-support/propagated-build-inputs' "$out/nix-support/"
   '';
+  meta.license = pythonLibxml2.meta.license;
 }
