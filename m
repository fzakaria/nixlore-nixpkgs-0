From: "Aether Chen" <15167799+chenjunyu19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mihomo: 1.19.11 -> 1.19.15
Date: Sat, 08 Nov 2025 03:17:43 +0000
Message-ID: <459644.patch.006a6b82db0b@nixpkgs.nixlore.dev>
In-Reply-To: <459644@nixpkgs.nixlore.dev>
References: <459644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459644/commits/006a6b82db0b5cc51508226f3cc8229c7108e97a
X-GitHub-Login: chenjunyu19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo/package.nix | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo/package.nix b/pkgs/by-name/mi/mihomo/package.nix
index 7ac8cdbdb218..917d06708271 100644
--- a/pkgs/by-name/mi/mihomo/package.nix
+++ b/pkgs/by-name/mi/mihomo/package.nix
@@ -8,29 +8,16 @@
 
 buildGoModule rec {
   pname = "mihomo";
-  version = "1.19.11";
+  version = "1.19.15";
 
   src = fetchFromGitHub {
     owner = "MetaCubeX";
     repo = "mihomo";
     rev = "v${version}";
-    hash = "sha256-nt2bnfKzGU+6gUaSqHfnbCnWLMDoAcISmlNYFeM4Xu8=";
+    hash = "sha256-WygZtgXikBq7jhXeppDD74WcV9STxUviQqx8Cz1R0X4=";
   };
 
-  patches = [
-    # https://github.com/MetaCubeX/mihomo/pull/2178
-    (fetchpatch {
-      url = "https://github.com/MetaCubeX/mihomo/commit/63ad95e10f40ffc90ec93497aac562765af7a471.patch";
-      hash = "sha256-ZE2dlr0t//Q1CVy2ql/TWuLEALdF1ZCYTOVK87bKWQg=";
-    })
-    # https://github.com/MetaCubeX/mihomo/pull/2177
-    (fetchpatch {
-      url = "https://github.com/MetaCubeX/mihomo/commit/b06ec5bef810ec8d009f52428188440df0484ce4.patch";
-      hash = "sha256-XQhlST4pa//+Bg5hWc2zADulz8FeEiHwB99Rw9o24b0=";
-    })
-  ];
-
-  vendorHash = "sha256-k/Zjnq07+Sg+dwwcAf+ziInaDvlXn3bEG+QuxZ5lcM8=";
+  vendorHash = "sha256-t+v+szM5uXRy173tAtRf+IqiGNHaL6nNRgf6OZmeJyQ=";
 
   excludedPackages = [ "./test" ];
 
