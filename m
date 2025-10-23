From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sonobus: add l1npengtul as maintainer
Date: Thu, 23 Oct 2025 10:51:25 +0000
Message-ID: <454848.patch.01354e86ae44@nixpkgs.nixlore.dev>
In-Reply-To: <454848@nixpkgs.nixlore.dev>
References: <454848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454848/commits/01354e86ae44d76666446f2e0dab5a1ffa3c4609
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonobus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/sonobus/package.nix b/pkgs/by-name/so/sonobus/package.nix
index c300bf7ce724..ccff9bc0cb01 100644
--- a/pkgs/by-name/so/sonobus/package.nix
+++ b/pkgs/by-name/so/sonobus/package.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       PowerUser64
+      l1npengtul
     ];
     platforms = lib.platforms.unix;
     mainProgram = "sonobus";
