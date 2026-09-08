From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio-headless: add license
Date: Tue, 08 Sep 2026 18:19:04 +0000
Message-ID: <561356.patch.82e90e1c2a2b@nixpkgs.nixlore.dev>
In-Reply-To: <561356@nixpkgs.nixlore.dev>
References: <561356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561356/commits/82e90e1c2a2b5b471e9c03636f48109683449461
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio-headless/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dr/drawio-headless/package.nix b/pkgs/by-name/dr/drawio-headless/package.nix
index abe65a51b82f..44349752154c 100644
--- a/pkgs/by-name/dr/drawio-headless/package.nix
+++ b/pkgs/by-name/dr/drawio-headless/package.nix
@@ -41,5 +41,6 @@ writeTextFile {
       tfc
     ];
     mainProgram = "drawio";
+    license = lib.licenses.mit; # Wrapper itself is MIT
   };
 }
