From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] louvre: add license
Date: Tue, 08 Sep 2026 19:25:45 +0000
Message-ID: <561391.patch.682b864192dd@nixpkgs.nixlore.dev>
In-Reply-To: <561391@nixpkgs.nixlore.dev>
References: <561391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561391/commits/682b864192dd1ddc328c721e9d951dd9dc5c1d12
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/louvre/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lo/louvre/package.nix b/pkgs/by-name/lo/louvre/package.nix
index 122e9bb7a5cc..14a78f15b6a9 100644
--- a/pkgs/by-name/lo/louvre/package.nix
+++ b/pkgs/by-name/lo/louvre/package.nix
@@ -79,5 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "louvre-views";
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl21Only;
   };
 })
