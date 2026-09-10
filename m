From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dub-to-nix: add license
Date: Thu, 10 Sep 2026 23:19:52 +0000
Message-ID: <562023.patch.7ad2b32e7f9d@nixpkgs.nixlore.dev>
In-Reply-To: <562023@nixpkgs.nixlore.dev>
References: <562023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562023/commits/7ad2b32e7f9dc8b8e26b6d269feec2471c5be0ba
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dlang/dub-to-nix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/dlang/dub-to-nix/default.nix b/pkgs/build-support/dlang/dub-to-nix/default.nix
index e7672023979f..4a148dcfc160 100644
--- a/pkgs/build-support/dlang/dub-to-nix/default.nix
+++ b/pkgs/build-support/dlang/dub-to-nix/default.nix
@@ -19,6 +19,7 @@ runCommand "dub-to-nix"
     version = lib.trivial.release;
     nativeBuildInputs = [ makeWrapper ];
     buildInputs = [ python3 ];
+    meta.license = lib.licenses.mit;
   }
   ''
     install -Dm755 ${./dub-to-nix.py} "$out/bin/dub-to-nix"
