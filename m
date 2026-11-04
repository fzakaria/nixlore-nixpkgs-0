From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calico-apiserver: 3.32.4 -> 3.33.1
Date: Wed, 04 Nov 2026 17:40:03 +0000
Message-ID: <583254.patch.3d9c3fb5e088@nixpkgs.nixlore.dev>
In-Reply-To: <583254@nixpkgs.nixlore.dev>
References: <583254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583254/commits/3d9c3fb5e08830dc8d7302179a066b960a1b7a07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/calico/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/calico/default.nix b/pkgs/applications/networking/cluster/calico/default.nix
index ae17389dae6a..01f5ca734624 100644
--- a/pkgs/applications/networking/cluster/calico/default.nix
+++ b/pkgs/applications/networking/cluster/calico/default.nix
@@ -14,16 +14,16 @@ builtins.mapAttrs
     }:
     buildGoModule rec {
       inherit pname;
-      version = "3.32.4";
+      version = "3.33.1";
 
       src = fetchFromGitHub {
         owner = "projectcalico";
         repo = "calico";
         rev = "v${version}";
-        hash = "sha256-d4wx4IjX0YaE0zw5aW0jInEY/sNmo/wsx7sI5BCFTC0=";
+        hash = "sha256-0VNV8lXxZCMbLCzWKhLmCbmeKnhlO8P25NkfXloiXaI=";
       };
 
-      vendorHash = "sha256-31cjX3KOR/OaI5a7rIAZh6fb26ftvbQI0mntYIQPpKo=";
+      vendorHash = "sha256-HEknAOqweFZN0nK0f0XbHf6tS1XTWDQ3/v2WPC+ezzQ=";
 
       inherit doCheck subPackages;
 
