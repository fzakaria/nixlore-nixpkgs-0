From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] notation: add vdemeester as maintainer
Date: Thu, 13 Nov 2025 15:04:35 +0000
Message-ID: <461273.patch.7cd32151f5cc@nixpkgs.nixlore.dev>
In-Reply-To: <461273@nixpkgs.nixlore.dev>
References: <461273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461273/commits/7cd32151f5cc1ee7964793fe1cff0f34dee42952
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/461273#issuecomment-3528411732

Co-authored-by: vdemeester <vincent@sbr.pm>
---
 pkgs/by-name/no/notation/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/notation/package.nix b/pkgs/by-name/no/notation/package.nix
index cd1895f03aed..6874459774c7 100644
--- a/pkgs/by-name/no/notation/package.nix
+++ b/pkgs/by-name/no/notation/package.nix
@@ -52,6 +52,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       jk
+      vdemeester
     ];
     mainProgram = "notation";
   };
