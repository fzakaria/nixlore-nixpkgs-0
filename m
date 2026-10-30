From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linear: 1.31.1 -> 1.32.8
Date: Fri, 30 Oct 2026 23:44:09 +0000
Message-ID: <581191.patch.62b53e133dbc@nixpkgs.nixlore.dev>
In-Reply-To: <581191@nixpkgs.nixlore.dev>
References: <581191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581191/commits/62b53e133dbc0c1138d251efd5b45f907d3781ec
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linear/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linear/package.nix b/pkgs/by-name/li/linear/package.nix
index 1ba2edf808ed..68c823069ef4 100644
--- a/pkgs/by-name/li/linear/package.nix
+++ b/pkgs/by-name/li/linear/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "linear";
-  version = "1.31.1";
+  version = "1.32.8";
 
   src = fetchurl {
     url = "https://releases.linear.app/Linear-${finalAttrs.version}-universal.dmg";
-    hash = "sha256-haZz9RdbcQiFbCqdy/S25aCsFoSKn3dFAkYL8NgoTYw=";
+    hash = "sha256-CNQrkXvEQGgjHUep4Urp/awsqV+mtFHoEPzaD3Vu1KM=";
   };
 
   strictDeps = true;
