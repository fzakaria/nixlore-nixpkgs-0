From: "Marcel" <34819524+MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages.esotefy: fix homepage to be a valid url
Date: Wed, 05 Nov 2025 14:24:56 +0000
Message-ID: <458834.patch.cebe312dcfef@nixpkgs.nixlore.dev>
In-Reply-To: <458834@nixpkgs.nixlore.dev>
References: <458834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458834/commits/cebe312dcfefde35f93532584701cc5fa9c1f236
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

search.nixos.org currently renders this as
https://search.nixos.org/git@github.com:Thumuss/brainfuck.git
---
 pkgs/by-name/ty/typst/typst-packages-from-universe.toml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
index 15b73161ad77..94db47726ccd 100644
--- a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
+++ b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
@@ -7076,7 +7076,7 @@ description = "A brainfuck implementation in pure Typst"
 license = [
     "MIT",
 ]
-homepage = "git@github.com:Thumuss/brainfuck.git"
+homepage = "https://github.com/Thumuss/brainfuck"
 
 [etykett."0.1.1"]
 url = "https://packages.typst.org/preview/etykett-0.1.1.tar.gz"
