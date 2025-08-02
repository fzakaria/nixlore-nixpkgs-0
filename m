From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] crispy-doom: add keenanweaver as maintainer
Date: Sat, 02 Aug 2025 11:15:41 +0000
Message-ID: <430346.patch.b4d2664f99b9@nixpkgs.nixlore.dev>
In-Reply-To: <430346@nixpkgs.nixlore.dev>
References: <430346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430346/commits/b4d2664f99b958674560389618f4b5c195373933
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crispy-doom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/crispy-doom/package.nix b/pkgs/by-name/cr/crispy-doom/package.nix
index a4993ef6c200..e2d5632915c5 100644
--- a/pkgs/by-name/cr/crispy-doom/package.nix
+++ b/pkgs/by-name/cr/crispy-doom/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       Gliczy
+      keenanweaver
       neonfuz
     ];
   };
