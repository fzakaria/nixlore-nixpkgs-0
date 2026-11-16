From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calico-cni-plugin: 3.32.3 -> 3.32.4
Date: Mon, 16 Nov 2026 20:28:27 +0000
Message-ID: <589159.patch.1b2d152346df@nixpkgs.nixlore.dev>
In-Reply-To: <589159@nixpkgs.nixlore.dev>
References: <589159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589159/commits/1b2d152346df290ee04ea61651847fbab433a938
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/calico/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/calico/default.nix b/pkgs/applications/networking/cluster/calico/default.nix
index 963fb637a92b..ae17389dae6a 100644
--- a/pkgs/applications/networking/cluster/calico/default.nix
+++ b/pkgs/applications/networking/cluster/calico/default.nix
@@ -14,16 +14,16 @@ builtins.mapAttrs
     }:
     buildGoModule rec {
       inherit pname;
-      version = "3.32.3";
+      version = "3.32.4";
 
       src = fetchFromGitHub {
         owner = "projectcalico";
         repo = "calico";
         rev = "v${version}";
-        hash = "sha256-mcsy+/32SNKm/pmOdu5ZxGXxa4dOnXSw8O21kmThAh4=";
+        hash = "sha256-d4wx4IjX0YaE0zw5aW0jInEY/sNmo/wsx7sI5BCFTC0=";
       };
 
-      vendorHash = "sha256-Hl+3pq+W0AOsnoSNG2T20NUXRC6MigGyzVZ8eQfxrXs=";
+      vendorHash = "sha256-31cjX3KOR/OaI5a7rIAZh6fb26ftvbQI0mntYIQPpKo=";
 
       inherit doCheck subPackages;
 
