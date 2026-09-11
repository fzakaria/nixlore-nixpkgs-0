From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git2cl: add license
Date: Fri, 11 Sep 2026 02:28:27 +0000
Message-ID: <562088.patch.5adced20ffd4@nixpkgs.nixlore.dev>
In-Reply-To: <562088@nixpkgs.nixlore.dev>
References: <562088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562088/commits/5adced20ffd4b9659b415c9ad19374f450aee2ae
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git2cl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/git2cl/package.nix b/pkgs/by-name/gi/git2cl/package.nix
index 4dd5912ec30a..91e7e937f768 100644
--- a/pkgs/by-name/gi/git2cl/package.nix
+++ b/pkgs/by-name/gi/git2cl/package.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Convert git logs to GNU style ChangeLog files";
     platforms = lib.platforms.unix;
     mainProgram = "git2cl";
+    license = lib.licenses.gpl3Plus;
   };
 })
