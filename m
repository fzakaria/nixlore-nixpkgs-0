From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/84] keycloak.plugins: update hashes after maven package update
Date: Mon, 19 Oct 2026 11:50:46 +0000
Message-ID: <575970.patch.e8d787644c1b@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/e8d787644c1b23f8b0629abc709efeb2cdbb2a08
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix b/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix
index 47c38b140f9b..36e7f992e69b 100644
--- a/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix
+++ b/pkgs/by-name/ke/keycloak/netzbegruenung-mfa-plugin.nix
@@ -21,9 +21,9 @@ maven.buildMavenPackage (finalAttrs: {
   mvnHash =
     let
       mvnHashes = {
-        "aarch64-darwin" = "sha256-D7inbJCs8r2RWY4TJMmxpiDPxy+o3xvdklzWNd5uZXk=";
-        "aarch64-linux" = "sha256-DS8LfIneN05OG201CK2bIUSV0fSUdku78Vt3FIZFmwQ=";
-        "x86_64-linux" = "sha256-k60cKLwN/VyWrErjIpgOvC+uYNbF2hkmCwO8MFVxvrI=";
+        "aarch64-darwin" = "sha256-wBflqfJlTZkSdLnM6BLh6y05maVRAAyXXwrHDarYYN0=";
+        "aarch64-linux" = "sha256-WOct8X9N9ToH0pQ7Ql/85pLVHNns1e5Jo+Oi0K3UKKs=";
+        "x86_64-linux" = "sha256-CTbdSww95kCUgrHmB5fQpR0pp+hvlM66/alm6VjiD1k=";
       };
     in
     mvnHashes.${stdenv.hostPlatform.system}
