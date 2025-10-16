From: "Redlonghead" <git@beardit.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pakku: 1.2.1 -> 1.3.2
Date: Thu, 16 Oct 2025 00:25:33 +0000
Message-ID: <452421.patch.db5f53dc540d@nixpkgs.nixlore.dev>
In-Reply-To: <452421@nixpkgs.nixlore.dev>
References: <452421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452421/commits/db5f53dc540dea261a85f623ca4fc1c089da9ed7
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pakku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
index a2797f8228d7..aabd286227cd 100644
--- a/pkgs/by-name/pa/pakku/package.nix
+++ b/pkgs/by-name/pa/pakku/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pakku";
-  version = "1.2.1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "juraj-hrivnak";
     repo = "Pakku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hWQq2awZV07wX4jK9K/QoXekrlZukuDv6CtY1O09ZkQ=";
+    hash = "sha256-PVET+A9LVWnqLCXz3R9EP7gk6GOViSzhRLrXTjNFPaA=";
   };
 
   gradleBuildTask = "jvmJar";
