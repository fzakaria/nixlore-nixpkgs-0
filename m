From: "Sav Tripodi" <sav@sanico.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] _1password-cli: add maintainer savtrip
Date: Tue, 24 Mar 2026 11:18:02 +0000
Message-ID: <503005.patch.04950f9a79da@nixpkgs.nixlore.dev>
In-Reply-To: <503005@nixpkgs.nixlore.dev>
References: <503005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503005/commits/04950f9a79dad1fab55db60396b3453a0ca9aadb
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/_1/_1password-cli/package.nix b/pkgs/by-name/_1/_1password-cli/package.nix
index c0a7115c1db8..cb9899f940ef 100644
--- a/pkgs/by-name/_1/_1password-cli/package.nix
+++ b/pkgs/by-name/_1/_1password-cli/package.nix
@@ -92,6 +92,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       joelburget
       khaneliman
+      savtrip
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
