From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-gateway-mesh: 4.1.3 -> 4.1.4
Date: Sat, 15 Aug 2026 16:58:07 +0000
Message-ID: <553036.patch.32a9abae664b@nixpkgs.nixlore.dev>
In-Reply-To: <553036@nixpkgs.nixlore.dev>
References: <553036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553036/commits/32a9abae664b7eb9f80dbed383257ef66ed30024
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix b/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
index 9b1b19441c1d..1a0851d09fed 100644
--- a/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
+++ b/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chirpstack-gateway-mesh";
-  version = "4.1.3";
+  version = "4.1.4";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack-gateway-mesh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t4W2G8NzVvcGp6nmCn4Wt9OUR9c7yceKdhDFb/RAk20=";
+    hash = "sha256-rZJO36PUj1W5mO/eVjL5DXpqjMoHyiAzpH3ntkWzWso=";
   };
 
-  cargoHash = "sha256-3292/Q9OCoxkIOgOwAle37Ltozt1CDGGeXw6lqT91kU=";
+  cargoHash = "sha256-RlsacitNZUWC5hzbERudFaoPMqWdlLO5fdVU5b7ZM9M=";
 
   nativeBuildInputs = [ protobuf ];
 
