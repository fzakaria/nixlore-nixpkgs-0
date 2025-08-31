From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] taizen: update github username NerdyPepper -> oppiliappan
Date: Sun, 31 Aug 2025 14:29:10 +0000
Message-ID: <438928.patch.32558c5e22e6@nixpkgs.nixlore.dev>
In-Reply-To: <438928@nixpkgs.nixlore.dev>
References: <438928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438928/commits/32558c5e22e6c9b7b16ca0134456377a9b367277
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taizen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taizen/package.nix b/pkgs/by-name/ta/taizen/package.nix
index 94c5cf104869..c5ea950928a3 100644
--- a/pkgs/by-name/ta/taizen/package.nix
+++ b/pkgs/by-name/ta/taizen/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage {
   version = "0-unstable-2023-06-05";
 
   src = fetchFromGitHub {
-    owner = "NerdyPepper";
+    owner = "oppiliappan";
     repo = "taizen";
     rev = "5486cd4f4c5aa4e0abbcee180ad2ec22839abd31";
     hash = "sha256-pGcD3+3Ds3U8NuNySaDnz0zzAvZlSDte1jRPdM5qrZA=";
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage {
 
   meta = with lib; {
     description = "Curses-based mediawiki browser";
-    homepage = "https://github.com/nerdypepper/taizen";
+    homepage = "https://github.com/oppiliappan/taizen";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
     mainProgram = "taizen";
