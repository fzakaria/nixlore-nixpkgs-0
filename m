From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland-proxy-virtwl: 0-unstable-2026-04-03 -> 0-unstable-2026-04-16
Date: Sun, 19 Apr 2026 23:23:58 +0000
Message-ID: <511594.patch.8ddd2e9e1658@nixpkgs.nixlore.dev>
In-Reply-To: <511594@nixpkgs.nixlore.dev>
References: <511594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511594/commits/8ddd2e9e1658e54bbb287a272cd0ba39ae84c698
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-proxy-virtwl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
index c40f2eaa3884..55ae2edd6ec4 100644
--- a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
+++ b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
@@ -9,13 +9,13 @@
 
 ocamlPackages.buildDunePackage {
   pname = "wayland-proxy-virtwl";
-  version = "0-unstable-2026-04-03";
+  version = "0-unstable-2026-04-16";
 
   src = fetchFromGitHub {
     owner = "talex5";
     repo = "wayland-proxy-virtwl";
-    rev = "34d499a119b9a903730144ba5836e70a73f812ac";
-    sha256 = "sha256-eU0HU0808Tp4Mw+RY2CZVikFIL1lk6rJg6lNVWj35jg=";
+    rev = "60e759ca3e4e26444c4956fb85e24b7944d4d81a";
+    sha256 = "sha256-cqBXINcJJ8yrNzvMHio+6+eO0PFGUWR+sZSvBDxxOvs=";
   };
 
   minimalOCamlVersion = "5.0";
