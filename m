From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comigo: 1.3.10 -> 1.4.0
Date: Wed, 25 Nov 2026 00:45:55 +0000
Message-ID: <592756.patch.3042d2791be9@nixpkgs.nixlore.dev>
In-Reply-To: <592756@nixpkgs.nixlore.dev>
References: <592756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592756/commits/3042d2791be9fb717e9361ae4ad90adb881b6929
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comigo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comigo/package.nix b/pkgs/by-name/co/comigo/package.nix
index 1a12bd897d92..dfec60ed16c2 100644
--- a/pkgs/by-name/co/comigo/package.nix
+++ b/pkgs/by-name/co/comigo/package.nix
@@ -6,16 +6,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "comigo";
-  version = "1.3.10";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "yumenaka";
     repo = "comigo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PWZrEsX/zg97CZgQgZECgSsp3/TU+LP7GviR1MUWqmA=";
+    hash = "sha256-HxrK8+EkFpEejoKEmkqhZvREyUxn9t8twvxxHdTKgZU=";
   };
 
-  vendorHash = "sha256-3dQw6GGkvSMlEVAVOqhylgEhvtbeZB9Vst0Vpg305VI=";
+  vendorHash = "sha256-JGNZnetNLjSiTUfJWzdnpL3kKVW7l0sLJuwL9gAPEU4=";
 
   subPackages = [ "." ];
 
