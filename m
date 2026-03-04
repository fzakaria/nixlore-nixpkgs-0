From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] ffado: use https for sources
Date: Wed, 04 Mar 2026 13:15:01 +0000
Message-ID: <496560.patch.ef9b812042b4@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/ef9b812042b4ec821495c5b2b278b8adc41db1c3
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ff/ffado/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ff/ffado/package.nix b/pkgs/by-name/ff/ffado/package.nix
index 9a9a8b6dd7d3..0258e15639d6 100644
--- a/pkgs/by-name/ff/ffado/package.nix
+++ b/pkgs/by-name/ff/ffado/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "http://www.ffado.org/files/libffado-${version}.tgz";
+    url = "https://www.ffado.org/files/libffado-${version}.tgz";
     hash = "sha256-xELFL60Ryv1VE7tOhGyFHxAchIT4karFRe0ZDo/U0Q8=";
   };
 
