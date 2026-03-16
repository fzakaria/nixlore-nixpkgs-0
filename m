From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: remove supinie from maintainers
Date: Mon, 16 Mar 2026 17:44:53 +0000
Message-ID: <500469.patch.8a379bb63cf5@nixpkgs.nixlore.dev>
In-Reply-To: <500469@nixpkgs.nixlore.dev>
References: <500469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500469/commits/8a379bb63cf5742911658dca78b0fb80a26dd950
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 7ce62bf3273f..c686d97ab69b 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -176,7 +176,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       hexa
-      supinie
     ];
     teams = with lib.teams; [ ngi ];
     mainProgram = "servo";
