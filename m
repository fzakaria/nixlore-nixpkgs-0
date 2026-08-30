From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calico-kube-controllers: 3.32.4 -> 3.33.1
Date: Sun, 30 Aug 2026 22:26:30 +0000
Message-ID: <558182.patch.da3f5b8d1e49@nixpkgs.nixlore.dev>
In-Reply-To: <558182@nixpkgs.nixlore.dev>
References: <558182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558182/commits/da3f5b8d1e496aa22eabb29f67c792ab8af21c79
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
 
