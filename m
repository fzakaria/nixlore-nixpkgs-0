From: "jaiganesh6999" <jaiganesh6999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] seowebchecker: fix maintainers formatting for treefmt
Date: Mon, 28 Sep 2026 15:14:01 +0000
Message-ID: <567907.patch.4a57a95db62f@nixpkgs.nixlore.dev>
In-Reply-To: <567907@nixpkgs.nixlore.dev>
References: <567907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567907/commits/4a57a95db62f9a422d96ffaf5a5b5ef5834cf4f7
X-GitHub-Login: jaiganesh6999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seowebchecker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/seowebchecker/package.nix b/pkgs/by-name/se/seowebchecker/package.nix
index 84685c16ab1d..fb0a02ce9e88 100644
--- a/pkgs/by-name/se/seowebchecker/package.nix
+++ b/pkgs/by-name/se/seowebchecker/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "Lightweight website SEO audit tool and CLI by SEOWebChecker";
     homepage = "https://seowebchecker.com/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
     mainProgram = "seowebchecker";
     platforms = lib.platforms.all;
   };
