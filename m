From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgv: 1.3.5 -> 1.3.6
Date: Mon, 15 Sep 2025 02:20:29 +0000
Message-ID: <443044.patch.6682f292234a@nixpkgs.nixlore.dev>
In-Reply-To: <443044@nixpkgs.nixlore.dev>
References: <443044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443044/commits/6682f292234a102c8f5e845f2ffd21af92a341aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qg/qgv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qg/qgv/package.nix b/pkgs/by-name/qg/qgv/package.nix
index d9ab3c7fc437..7c7a72403686 100644
--- a/pkgs/by-name/qg/qgv/package.nix
+++ b/pkgs/by-name/qg/qgv/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qgv";
-  version = "1.3.5";
+  version = "1.3.6";
 
   src = fetchFromGitHub {
     owner = "gepetto";
     repo = "qgv";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NUMCVqXw7euwxm4vISU8qYFfvV5HbAJsj/IjyxEjCPw=";
+    hash = "sha256-602+CQAScZPNkuudwbRS1NJYYSoQCDwcRJcj8cS/10Q=";
   };
 
   buildInputs = [
