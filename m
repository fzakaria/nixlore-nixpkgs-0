From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pell: change rev which does not exist
Date: Thu, 18 Dec 2025 04:40:26 +0000
Message-ID: <471880.patch.2cb78170ca80@nixpkgs.nixlore.dev>
In-Reply-To: <471880@nixpkgs.nixlore.dev>
References: <471880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471880/commits/2cb78170ca80b9e81db36a1ee6f33dc2c31d9928
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pell/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/pell/package.nix b/pkgs/by-name/pe/pell/package.nix
index 2a6531a90b10..be79f86747e2 100644
--- a/pkgs/by-name/pe/pell/package.nix
+++ b/pkgs/by-name/pe/pell/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "ebzzry";
     repo = "pell";
-    rev = "f251625ece6bb5517227970287119e7d2dfcea8b";
+    rev = "3b8a9a59c4a8671705805edb7be7c35b1654971f";
     sha256 = "0k8m1lv2kyrs8fylxmbgxg3jn65g57frf2bndc82gkr5svwb554a";
   };
 
