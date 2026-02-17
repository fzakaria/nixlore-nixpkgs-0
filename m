From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.spectacle: remove useless parentheses
Date: Tue, 17 Feb 2026 12:58:13 +0000
Message-ID: <491386.patch.ea4b22a9a999@nixpkgs.nixlore.dev>
In-Reply-To: <491386@nixpkgs.nixlore.dev>
References: <491386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491386/commits/ea4b22a9a9990e4daebd7ed5554c1980757e3888
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/spectacle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/plasma/spectacle/default.nix b/pkgs/kde/plasma/spectacle/default.nix
index 3ecbb17b42f0..7b158359610b 100644
--- a/pkgs/kde/plasma/spectacle/default.nix
+++ b/pkgs/kde/plasma/spectacle/default.nix
@@ -8,7 +8,7 @@
   tesseract5,
 }:
 let
-  tesseract = (tesseract5.override { enableLanguages = tesseractLanguages; });
+  tesseract = tesseract5.override { enableLanguages = tesseractLanguages; };
 in
 mkKdeDerivation {
   pname = "spectacle";
