From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyd: add homepage
Date: Mon, 05 Jan 2026 16:26:37 +0000
Message-ID: <477201.patch.e7289113ede8@nixpkgs.nixlore.dev>
In-Reply-To: <477201@nixpkgs.nixlore.dev>
References: <477201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477201/commits/e7289113ede8d24adbb7c2c285f8e5192c9709ab
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/keyd/package.nix b/pkgs/by-name/ke/keyd/package.nix
index 866c89a8fbfb..44cfc0eba9f6 100644
--- a/pkgs/by-name/ke/keyd/package.nix
+++ b/pkgs/by-name/ke/keyd/package.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Key remapping daemon for Linux";
+    homepage = "https://github.com/rvaiya/keyd";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ alfarel ];
     platforms = lib.platforms.linux;
