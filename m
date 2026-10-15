From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sensu-go-agent: 6.14.2 -> 6.15.0
Date: Thu, 15 Oct 2026 15:34:52 +0000
Message-ID: <574507.patch.3bd5077ee41b@nixpkgs.nixlore.dev>
In-Reply-To: <574507@nixpkgs.nixlore.dev>
References: <574507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574507/commits/3bd5077ee41b64457ab5b8dfc74bbf6a18bf3dd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/sensu-go/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/sensu-go/default.nix b/pkgs/servers/monitoring/sensu-go/default.nix
index 8a8f1afb3b8e..814e017fb58c 100644
--- a/pkgs/servers/monitoring/sensu-go/default.nix
+++ b/pkgs/servers/monitoring/sensu-go/default.nix
@@ -14,19 +14,19 @@ let
     }:
     buildGoModule rec {
       inherit pname;
-      version = "6.14.2";
+      version = "6.15.0";
       shortRev = "591ed6e"; # for internal version info
 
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
 
