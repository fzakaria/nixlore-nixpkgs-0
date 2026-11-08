From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmc-linux: 2.40 -> 2.41
Date: Sun, 08 Nov 2026 05:54:49 +0000
Message-ID: <584838.patch.de7e710d8fbe@nixpkgs.nixlore.dev>
In-Reply-To: <584838@nixpkgs.nixlore.dev>
References: <584838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584838/commits/de7e710d8fbe3acc2fc5b3a05ff5c09b1bd97e8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmc-linux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asmc-linux/package.nix b/pkgs/by-name/as/asmc-linux/package.nix
index 85576efa2570..cb7ef8d79cdf 100644
--- a/pkgs/by-name/as/asmc-linux/package.nix
+++ b/pkgs/by-name/as/asmc-linux/package.nix
@@ -6,12 +6,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "asmc-linux";
-  version = "2.40";
+  version = "2.41";
   src = fetchFromGitHub {
     owner = "nidud";
     repo = "asmc_linux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5fbfLYQEoeAJJqZJ4Rs8WcHm2hD05OZOirNVxY66SdM=";
+    hash = "sha256-2Otg/l0xwNfp0x9wStCTh06Y+/b0vKHELvRsJfkeRK0=";
   };
 
   enableParallelBuilding = true;
