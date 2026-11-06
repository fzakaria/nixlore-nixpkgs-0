From: "Jack Rhoa" <dev@jackrhoa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maccy: add jackrhoa to maintainers
Date: Fri, 06 Nov 2026 17:27:49 +0000
Message-ID: <584099.patch.825aad19004e@nixpkgs.nixlore.dev>
In-Reply-To: <584099@nixpkgs.nixlore.dev>
References: <584099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584099/commits/825aad19004e4327963626f6f371f8dd5f543b20
X-GitHub-Login: jackrhoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maccy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/maccy/package.nix b/pkgs/by-name/ma/maccy/package.nix
index 7559dc7688b8..9c42545ea90f 100644
--- a/pkgs/by-name/ma/maccy/package.nix
+++ b/pkgs/by-name/ma/maccy/package.nix
@@ -35,6 +35,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       emilytrau
       baongoc124
+      jackrhoa
     ];
     platforms = lib.platforms.darwin;
   };
