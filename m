From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gap-minimal: 4.14.0 -> 4.15.0
Date: Mon, 29 Sep 2025 03:34:47 +0000
Message-ID: <447062.patch.06a2682b74de@nixpkgs.nixlore.dev>
In-Reply-To: <447062@nixpkgs.nixlore.dev>
References: <447062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447062/commits/06a2682b74de25d7c4c7552e67dd10462f750556
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gap/package.nix b/pkgs/by-name/ga/gap/package.nix
index 73df812a7cc2..5e266fd2eb07 100644
--- a/pkgs/by-name/ga/gap/package.nix
+++ b/pkgs/by-name/ga/gap/package.nix
@@ -71,11 +71,11 @@ in
 stdenv.mkDerivation rec {
   pname = "gap";
   # https://www.gap-system.org/Releases/
-  version = "4.14.0";
+  version = "4.15.0";
 
   src = fetchurl {
     url = "https://github.com/gap-system/gap/releases/download/v${version}/gap-${version}.tar.gz";
-    sha256 = "sha256-hF9ScsJv6xuOue8pS/BUXyZMH+WhmwYBu8ZdedlQZIc=";
+    sha256 = "sha256-k8ffl98SZcD56mqbVXixIonVqzrtKTbP1ZJxDPpzYJ4=";
   };
 
   # remove all non-essential packages (which take up a lot of space)
