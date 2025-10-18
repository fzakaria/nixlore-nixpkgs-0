From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-meet-electron: 2025.2.0 -> 2025.10.0
Date: Sat, 18 Oct 2025 13:49:16 +0000
Message-ID: <453230.patch.647027f19860@nixpkgs.nixlore.dev>
In-Reply-To: <453230@nixpkgs.nixlore.dev>
References: <453230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453230/commits/647027f1986008c40acdfd973dcbc61b491f4a60
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-meet-electron/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-meet-electron/package.nix b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
index 28dae1858b50..9ca0d91a7b48 100644
--- a/pkgs/by-name/ji/jitsi-meet-electron/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
@@ -16,13 +16,13 @@
 
 buildNpmPackage rec {
   pname = "jitsi-meet-electron";
-  version = "2025.2.0";
+  version = "2025.10.0";
 
   src = fetchFromGitHub {
     owner = "jitsi";
     repo = "jitsi-meet-electron";
     rev = "v${version}";
-    hash = "sha256-Pk62BpfXblRph3ktxy8eF9umRmPRZbZGjRWduy+3z+s=";
+    hash = "sha256-GKsTM/dDwt8JnV0TKe3kc9bcnPatJjX60/Ou/4aG4VA=";
   };
 
   nativeBuildInputs = [
@@ -41,7 +41,7 @@ buildNpmPackage rec {
     zlib
   ];
 
-  npmDepsHash = "sha256-TckV91RJo06OKb8nIvxBCxu28qyHtA/ACDshOlaCQxA=";
+  npmDepsHash = "sha256-kcq3N49F7KYQx3L7Ip5JlmRjxLW6nYPul6WCdLp4ozI=";
 
   makeCacheWritable = true;
 
