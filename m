From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello-cpp: add license
Date: Thu, 10 Sep 2026 23:43:29 +0000
Message-ID: <562029.patch.1e7325d21459@nixpkgs.nixlore.dev>
In-Reply-To: <562029@nixpkgs.nixlore.dev>
References: <562029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562029/commits/1e7325d214598dbf173e6ca50e6fdf9a2ca599d7
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello-cpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/hello-cpp/package.nix b/pkgs/by-name/he/hello-cpp/package.nix
index 7e2259fb1aea..6951fea203ce 100644
--- a/pkgs/by-name/he/hello-cpp/package.nix
+++ b/pkgs/by-name/he/hello-cpp/package.nix
@@ -18,5 +18,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.all;
     maintainers = stdenv.meta.maintainers or [ ];
     mainProgram = "hello-cpp";
+    license = lib.licenses.mit;
   };
 }
