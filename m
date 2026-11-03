From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] darwin.mkAppleDerivation: use ninjaMinimal
Date: Tue, 03 Nov 2026 16:16:41 +0000
Message-ID: <582736.patch.542c662d5cb4@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736/commits/542c662d5cb41910a29e3336a8464b6310fb8102
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/mk-apple-derivation/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/mk-apple-derivation/default.nix b/pkgs/os-specific/darwin/mk-apple-derivation/default.nix
index f727a62423ac..c52ceea8e983 100644
--- a/pkgs/os-specific/darwin/mk-apple-derivation/default.nix
+++ b/pkgs/os-specific/darwin/mk-apple-derivation/default.nix
@@ -2,7 +2,7 @@
   lib,
   bootstrapStdenv,
   meson,
-  ninja,
+  ninjaMinimal,
   runCommand,
   sourceRelease,
   xcodeProjectCheckHook,
@@ -71,7 +71,7 @@ lib.extendMkDerivation {
 
         nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [
           meson
-          ninja
+          ninjaMinimal
           xcodeProjectCheckHook
         ];
 
