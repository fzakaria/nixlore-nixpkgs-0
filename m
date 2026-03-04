From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] enlightenment.efl: use https for sources
Date: Wed, 04 Mar 2026 13:14:53 +0000
Message-ID: <496560.patch.32debf46638b@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/32debf46638b901c9e17b569bde70ee00cd70d9b
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/desktops/enlightenment/efl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index aa5c08282527..ecf4c384c02c 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
   version = "1.28.1";
 
   src = fetchurl {
-    url = "http://download.enlightenment.org/rel/libs/${pname}/${pname}-${version}.tar.xz";
+    url = "https://download.enlightenment.org/rel/libs/${pname}/${pname}-${version}.tar.xz";
     sha256 = "sha256-hM9hRfnMgr//aQAFviQ5LI88UvjgD/BNjuo3FCnAlCQ=";
   };
 
