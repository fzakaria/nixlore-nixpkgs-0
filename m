From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memcached-exporter: 0.16.0 -> 0.17.0
Date: Fri, 14 Aug 2026 22:02:22 +0000
Message-ID: <552805.patch.bb92c00eea8b@nixpkgs.nixlore.dev>
In-Reply-To: <552805@nixpkgs.nixlore.dev>
References: <552805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552805/commits/bb92c00eea8b34b4bc4d6701d77df75db7ce0fd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memcached-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/memcached-exporter/package.nix b/pkgs/by-name/me/memcached-exporter/package.nix
index 3f6bbe850cc4..e5962085a504 100644
--- a/pkgs/by-name/me/memcached-exporter/package.nix
+++ b/pkgs/by-name/me/memcached-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "memcached-exporter";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "memcached_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KZWr/BFarH8eamc9MTVDW0vEeQiXAAVyOkCQNheHVdw=";
+    hash = "sha256-VTEkRibS6jtLqHhUDZFDeaPf438fuemfBMzOj3iRBWw=";
   };
 
-  vendorHash = "sha256-Um2HUUfaA2tKnX82R0qmW0N+va56GGlED2OoTea3icU=";
+  vendorHash = "sha256-LdkE6seovYH1Srkn2mCR3VJugoCHz3fZJJuhKKdtGVo=";
 
   # Tests touch the network
   doCheck = false;
