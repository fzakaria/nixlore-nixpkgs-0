From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/fish: Remove redundant deroff.py script
Date: Mon, 10 Nov 2025 12:19:01 +0000
Message-ID: <460330.patch.c74faa8b1940@nixpkgs.nixlore.dev>
In-Reply-To: <460330@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330/commits/c74faa8b19407cf7fc069b1a161c6739fa19a9f2
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 903752bc9a54..fcec77aaf417 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -259,7 +259,6 @@ in
               name = "fish_patched-completion-generator";
               srcs = [
                 "${cfg.package}/share/fish/tools/create_manpage_completions.py"
-                "${cfg.package}/share/fish/tools/deroff.py"
               ];
               unpackCmd = "cp $curSrc $(basename $curSrc)";
               sourceRoot = ".";
