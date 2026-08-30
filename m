From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calico-cni-plugin: 3.32.1 -> 3.32.3
Date: Sun, 30 Aug 2026 22:10:47 +0000
Message-ID: <558178.patch.0aded12b55cb@nixpkgs.nixlore.dev>
In-Reply-To: <558178@nixpkgs.nixlore.dev>
References: <558178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558178/commits/0aded12b55cb66b83987711382897b784fa3caeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/calico/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/calico/default.nix b/pkgs/applications/networking/cluster/calico/default.nix
index f3ecf6fe82c8..963fb637a92b 100644
--- a/pkgs/applications/networking/cluster/calico/default.nix
+++ b/pkgs/applications/networking/cluster/calico/default.nix
@@ -14,16 +14,16 @@ builtins.mapAttrs
     }:
     buildGoModule rec {
       inherit pname;
-      version = "3.32.1";
+      version = "3.32.3";
 
       src = fetchFromGitHub {
         owner = "projectcalico";
         repo = "calico";
         rev = "v${version}";
-        hash = "sha256-5xC/QleaI1UhtKkDVOydb2QAhE3kCV54pOIxqU6Valw=";
+        hash = "sha256-mcsy+/32SNKm/pmOdu5ZxGXxa4dOnXSw8O21kmThAh4=";
       };
 
-      vendorHash = "sha256-XDf3DaHa18E7OZPrgr7+uCbbumcjG7Yj4umll0BnifY=";
+      vendorHash = "sha256-Hl+3pq+W0AOsnoSNG2T20NUXRC6MigGyzVZ8eQfxrXs=";
 
       inherit doCheck subPackages;
 
