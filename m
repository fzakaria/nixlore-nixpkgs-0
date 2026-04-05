From: "nttis" <nttis@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] luau: add nttis to maintainers
Date: Sun, 05 Apr 2026 14:51:41 +0000
Message-ID: <506971.patch.21f0a6fddd64@nixpkgs.nixlore.dev>
In-Reply-To: <506971@nixpkgs.nixlore.dev>
References: <506971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506971/commits/21f0a6fddd64972f4f17c4c197e6a0c07542cc80
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index f7674784705b..f715b01a13e3 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -110,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       prince213
       HeitorAugustoLN
+      nttis
     ];
     mainProgram = "luau";
   };
