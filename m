From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intelli-shell: 3.4.8 -> 3.5.0
Date: Wed, 09 Dec 2026 14:19:42 +0000
Message-ID: <599857.patch.2345d9e975a0@nixpkgs.nixlore.dev>
In-Reply-To: <599857@nixpkgs.nixlore.dev>
References: <599857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599857/commits/2345d9e975a099350d3bbb3fbd4f61e781c82bcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intelli-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
index 63a9acdb17c2..0085fe86b7ca 100644
--- a/pkgs/by-name/in/intelli-shell/package.nix
+++ b/pkgs/by-name/in/intelli-shell/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "intelli-shell";
-  version = "3.4.8";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "lasantosr";
     repo = "intelli-shell";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qCeNXobiI3KVZaRMWkEoVRBrk7Bjc+udp/ZDv+tGUMQ=";
+    hash = "sha256-rn97yA6iIktwupBXN5MezR05VidOGISXQZndFmgsb54=";
   };
 
-  cargoHash = "sha256-O0u+VF0flYGO2xw8oxfZYbeHFOB6MqiAoiBIlEneMpg=";
+  cargoHash = "sha256-3yZUaXwX9iqVwI7mwLRbtIuglvMCs9vYs34QXQs/BVQ=";
 
   nativeBuildInputs = [
     pkg-config
