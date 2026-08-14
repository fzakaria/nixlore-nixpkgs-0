From: "uzz" <uzz@rzn.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ergohaven-entropy: 0.3.4 -> 0.3.20
Date: Fri, 14 Aug 2026 13:01:32 +0000
Message-ID: <552644.patch.911bde35fac1@nixpkgs.nixlore.dev>
In-Reply-To: <552644@nixpkgs.nixlore.dev>
References: <552644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552644/commits/911bde35fac11acafa3671a2969740e4369c33b5
X-GitHub-Login: AlexBSoD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ergohaven-entropy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
index c2daca907a89..108f94778a25 100644
--- a/pkgs/by-name/er/ergohaven-entropy/package.nix
+++ b/pkgs/by-name/er/ergohaven-entropy/package.nix
@@ -35,16 +35,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ergohaven-entropy";
-  version = "0.3.4";
+  version = "0.3.20";
 
   src = fetchFromGitHub {
     owner = "ergohaven";
     repo = "entropy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+8MuDAGYZuSB/oBiP9pUgDzaRG0tpU8pbtJ5qGZeK9w=";
+    hash = "sha256-8RvndwWHNnktqGXDzBOml8jBzHTH6SRtiwx/qIpuYq8=";
   };
 
-  cargoHash = "sha256-N6VlBT0isBLo/9b1gVOuN/d0GewB5oeanKboYSQQPR0=";
+  cargoHash = "sha256-8Gbdf2BLF2QYDXwYp1rCUEfjE62/sQLc+6vm5avIppo=";
 
   __structuredAttrs = true;
 
