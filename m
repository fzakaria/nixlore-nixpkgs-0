From: "nttis" <nttis@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] luau: add nttis to maintainers
Date: Mon, 02 Mar 2026 09:41:09 +0000
Message-ID: <495765.patch.d6bd30a52b36@nixpkgs.nixlore.dev>
In-Reply-To: <495765@nixpkgs.nixlore.dev>
References: <495765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495765/commits/d6bd30a52b3618d29b4d65aef1a00b9ef4628be8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index 91b834f91371..5c275fdebb0b 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -109,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       prince213
       HeitorAugustoLN
+      nttis
     ];
     mainProgram = "luau";
   };
