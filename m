From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] adcskiller: fix version date
Date: Fri, 07 Aug 2026 01:26:15 +0000
Message-ID: <550063.patch.44b66f8a3884@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/44b66f8a38848892a089bec64120f72bbca32a79
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grimlockx/ADCSKiller/commit/d74bfea91f24a09df74262998d60f213609b45c6 was made at 2023-05-19
---
 pkgs/by-name/ad/adcskiller/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adcskiller/package.nix b/pkgs/by-name/ad/adcskiller/package.nix
index f7fc354e5cb5..6bafb6fb761d 100644
--- a/pkgs/by-name/ad/adcskiller/package.nix
+++ b/pkgs/by-name/ad/adcskiller/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "adcskiller";
-  version = "0-unstable-2024-05-19";
+  version = "0-unstable-2023-05-19";
   pyproject = false;
 
   src = fetchFromGitHub {
