From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usbvfiod: add Noi0103 to maintainers
Date: Tue, 17 Nov 2026 16:06:54 +0000
Message-ID: <589568.patch.1de39029f3bd@nixpkgs.nixlore.dev>
In-Reply-To: <589568@nixpkgs.nixlore.dev>
References: <589568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589568/commits/1de39029f3bdd14f54a581e72a8af9d45fb1c1ba
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbvfiod/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/us/usbvfiod/package.nix b/pkgs/by-name/us/usbvfiod/package.nix
index 569ffe5f8ec3..fa16a378d8ba 100644
--- a/pkgs/by-name/us/usbvfiod/package.nix
+++ b/pkgs/by-name/us/usbvfiod/package.nix
@@ -40,6 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       lbeierlieb
       snu
+      noi0103
     ];
     platforms = [
       "aarch64-linux"
