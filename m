From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] manix: add iogamaster to maintainers
Date: Sat, 30 May 2026 19:22:16 +0000
Message-ID: <526091.patch.00d4449b7b41@nixpkgs.nixlore.dev>
In-Reply-To: <526091@nixpkgs.nixlore.dev>
References: <526091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526091/commits/00d4449b7b417969fe0bab5afb29862b486ca3f2
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/manix/package.nix b/pkgs/by-name/ma/manix/package.nix
index b9ecc5730be3..63bf47b0d4d6 100644
--- a/pkgs/by-name/ma/manix/package.nix
+++ b/pkgs/by-name/ma/manix/package.nix
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       lecoqjacob
+      iogamaster
     ];
     mainProgram = "manix";
   };
