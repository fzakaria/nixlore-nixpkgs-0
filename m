From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-speed-cli: 1.0.8 -> 1.0.9
Date: Wed, 07 Oct 2026 03:02:06 +0000
Message-ID: <571161.patch.cc24e60e5ffd@nixpkgs.nixlore.dev>
In-Reply-To: <571161@nixpkgs.nixlore.dev>
References: <571161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571161/commits/cc24e60e5ffdcb9cb5845e0db3f10fb56727b030
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-speed-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-speed-cli/package.nix b/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
index b2347c80fc97..083f56543321 100644
--- a/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
+++ b/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cloudflare-speed-cli";
-  version = "1.0.8";
+  version = "1.0.9";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kavehtehrani";
     repo = "cloudflare-speed-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zEnl8Xd23RzRzV2VhUUfMPubhT3SnvBpwDo4oNV/x98=";
+    hash = "sha256-a8iDRuWZ5Stpt/jCZ1tZ5L2N+dju5jKSNRwgCSDnFJU=";
   };
 
-  cargoHash = "sha256-2kVzz86g+ctoHSpllB2n+jf1izSgixG0yaUtxWqYXCE=";
+  cargoHash = "sha256-qEDein5Jn83/qKcNU5jPSVC0+eMmOQqQn6RdfSq56QY=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
