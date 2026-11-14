From: "Lennart Kolmodin" <kolmodin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcc: 0.318.2 -> 0.319.0
Date: Sat, 14 Nov 2026 15:42:49 +0000
Message-ID: <588241.patch.285e6fd0267b@nixpkgs.nixlore.dev>
In-Reply-To: <588241@nixpkgs.nixlore.dev>
References: <588241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588241/commits/285e6fd0267b3b51d8e1fb9daf6990938ee35f27
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/evcc-io/evcc/releases/tag/0.319.0
---
 pkgs/by-name/ev/evcc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ev/evcc/package.nix b/pkgs/by-name/ev/evcc/package.nix
index fc1169de5a06..afbdfbd07a2e 100644
--- a/pkgs/by-name/ev/evcc/package.nix
+++ b/pkgs/by-name/ev/evcc/package.nix
@@ -17,16 +17,16 @@
 }:
 
 let
-  version = "0.318.2";
+  version = "0.319.0";
 
   src = fetchFromGitHub {
     owner = "evcc-io";
     repo = "evcc";
     tag = version;
-    hash = "sha256-b6db9WVRUQq/28kv1HJrQ6cEAyK7YKdbPQXKwQ+VHCQ=";
+    hash = "sha256-pNz+TmtqQfbXQsKy3qSbtehL9vP+rUugUAFreDiI1sQ=";
   };
 
-  vendorHash = "sha256-8738Fg/IBk+pD/4x/xWZbz3eSdAtFxGnFztyHI94VbI=";
+  vendorHash = "sha256-kowvyn9fbPUeX8PBALALbbNQSDkk0u+B4crIi2AaLVs=";
 
   commonMeta = {
     license = lib.licenses.mit;
@@ -40,7 +40,7 @@ buildGo127Module rec {
 
   npmDeps = fetchNpmDeps {
     inherit src;
-    hash = "sha256-fg4lk4O1PfZw0iK38FK0TSRTnVj6S/S2DATVtiJ6imE=";
+    hash = "sha256-7x78FhRa21lEa6Y0/zlM61DnpAG/1t+cORptyqWPJrA=";
   };
 
   nativeBuildInputs = [
