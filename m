From: "xoconoch" <github@cordovault.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openscad: add xoconoch as a maintainer
Date: Mon, 29 Jun 2026 00:32:18 +0000
Message-ID: <536489.patch.576a3ba1e86f@nixpkgs.nixlore.dev>
In-Reply-To: <536489@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489/commits/576a3ba1e86ffb9f3e5d614488d02c38332ce965
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
index e7f21c4c9df1..9b3381b4b645 100644
--- a/pkgs/by-name/op/openscad/package.nix
+++ b/pkgs/by-name/op/openscad/package.nix
@@ -207,6 +207,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       bjornfor
       raskin
+      xoconoch
     ];
     mainProgram = "openscad";
   };
