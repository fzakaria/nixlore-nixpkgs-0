From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cups-brother-hl3170cdw: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 16:11:00 +0000
Message-ID: <472437.patch.a230a96bad57@nixpkgs.nixlore.dev>
In-Reply-To: <472437@nixpkgs.nixlore.dev>
References: <472437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472437/commits/a230a96bad573a21ab3144c4f7d892286eeccc21
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-brother-hl3170cdw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cups-brother-hl3170cdw/package.nix b/pkgs/by-name/cu/cups-brother-hl3170cdw/package.nix
index 527078cbe32f..482082e54277 100644
--- a/pkgs/by-name/cu/cups-brother-hl3170cdw/package.nix
+++ b/pkgs/by-name/cu/cups-brother-hl3170cdw/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
       --replace-fail "exec[300]" "exec[400]"
   '';
 
-  makeFlags = [ "-C brcupsconfig" ];
+  makeFlags = [ "--directory=brcupsconfig" ];
 
   installPhase = ''
     runHook preInstall
