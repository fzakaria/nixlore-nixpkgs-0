From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sensu-go-backend: 6.14.2 -> 6.15.0
Date: Thu, 15 Oct 2026 15:37:59 +0000
Message-ID: <574508.patch.2b58b1a8af7a@nixpkgs.nixlore.dev>
In-Reply-To: <574508@nixpkgs.nixlore.dev>
References: <574508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574508/commits/2b58b1a8af7aea97f67662fbda2403589a38d0b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/sensu-go/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/sensu-go/default.nix b/pkgs/servers/monitoring/sensu-go/default.nix
index 8a8f1afb3b8e..f7ed7a3d69ad 100644
--- a/pkgs/servers/monitoring/sensu-go/default.nix
+++ b/pkgs/servers/monitoring/sensu-go/default.nix
@@ -14,19 +14,19 @@ let
     }:
     buildGoModule rec {
       inherit pname;
-      version = "6.14.2";
-      shortRev = "591ed6e"; # for internal version info
+      version = "6.15.0";
+      shortRev = "eb212de"; # for internal version info
 
       src = fetchFromGitHub {
         owner = "sensu";
         repo = "sensu-go";
         rev = "v${version}";
-        sha256 = "sha256-DlJneEAmkWqM5SgbUvvFmiSZzapQd+IpMivlB9r47W8=";
+        sha256 = "sha256-Q9IZ+ANy+B1YuzkwPqQAJ8c8nSbuSzVg7JrUGOGHibs=";
       };
 
       inherit subPackages postInstall;
 
-      vendorHash = "sha256-iNIpUABozQpnBUiWBrp2ii4mNRKKJtChLiHnlaEQqvU=";
+      vendorHash = "sha256-tPI9dNOD1OnkBy1PDs3insRp7+2j7gyMELl29QsGU9w=";
 
       doCheck = false;
 
