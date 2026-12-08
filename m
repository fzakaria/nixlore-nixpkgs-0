From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sensu-go-agent: 6.15.0 -> 6.16.0
Date: Tue, 08 Dec 2026 10:59:55 +0000
Message-ID: <599187.patch.e6d7baac4d6e@nixpkgs.nixlore.dev>
In-Reply-To: <599187@nixpkgs.nixlore.dev>
References: <599187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599187/commits/e6d7baac4d6e13faa43b1cf45d6a74fb86b30761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/sensu-go/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/sensu-go/default.nix b/pkgs/servers/monitoring/sensu-go/default.nix
index 814e017fb58c..a1b8676ca043 100644
--- a/pkgs/servers/monitoring/sensu-go/default.nix
+++ b/pkgs/servers/monitoring/sensu-go/default.nix
@@ -14,19 +14,19 @@ let
     }:
     buildGoModule rec {
       inherit pname;
-      version = "6.15.0";
+      version = "6.16.0";
       shortRev = "591ed6e"; # for internal version info
 
       src = fetchFromGitHub {
         owner = "sensu";
         repo = "sensu-go";
         rev = "v${version}";
-        sha256 = "sha256-Q9IZ+ANy+B1YuzkwPqQAJ8c8nSbuSzVg7JrUGOGHibs=";
+        sha256 = "sha256-iw4mCpv4NVKsjKoo78ahDaBrlYxnikUck7c4fghlLXw=";
       };
 
       inherit subPackages postInstall;
 
-      vendorHash = "sha256-tPI9dNOD1OnkBy1PDs3insRp7+2j7gyMELl29QsGU9w=";
+      vendorHash = "sha256-aPS1UOYkYqsRUKGQlWtHomP13utHDZYih/74kpndUs8=";
 
       doCheck = false;
 
