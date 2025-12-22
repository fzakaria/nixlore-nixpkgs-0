From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] holo-cli: 0.5.0-unstable-2025-09-22 -> 0-unstable-2026-04-28
Date: Mon, 22 Dec 2025 06:48:31 +0000
Message-ID: <473191.patch.f1692c05dd34@nixpkgs.nixlore.dev>
In-Reply-To: <473191@nixpkgs.nixlore.dev>
References: <473191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473191/commits/f1692c05dd344109732cd0c579749bf4b351033b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/holo-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
index e3efcf600528..6987ae0d19c0 100644
--- a/pkgs/by-name/ho/holo-cli/package.nix
+++ b/pkgs/by-name/ho/holo-cli/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "holo-cli";
-  version = "0.5.0-unstable-2025-09-22";
+  version = "0-unstable-2026-04-28";
 
   src = fetchFromGitHub {
     owner = "holo-routing";
     repo = "holo-cli";
-    rev = "7d99e7de5eb5226728ee57153c03362c90eb65b2";
-    hash = "sha256-O509LNSpak+MJPQheYLPtJQcNGPyZLMHMasKScoVnls=";
+    rev = "93fb16c16d58c71dc0513b06fcbb2a88b606bd8c";
+    hash = "sha256-jKj0PQ3FqyK/QbOG31tCKoLnbip+hdzYkQII4AWVHow=";
   };
 
-  cargoHash = "sha256-bsoxWjOMzRRtFGEaaqK0/adhGpDcejCIY0Pzw1HjQ5U=";
+  cargoHash = "sha256-EDjWmEdhXSs5IztHGSHU0KTUyRUN3qV5Pmk7kdLcgfA=";
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   # Use rust nightly features
