From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criu: 4.3 -> 4.3.1
Date: Mon, 30 Nov 2026 05:51:28 +0000
Message-ID: <595397.patch.f80c6ebb48bc@nixpkgs.nixlore.dev>
In-Reply-To: <595397@nixpkgs.nixlore.dev>
References: <595397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595397/commits/f80c6ebb48bcc6a7a1df41b2e0f7d7ef796420c3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/checkpoint-restore/criu/releases/tag/v4.3.1
https://github.com/checkpoint-restore/criu/compare/v4.3...v4.3.1
https://github.com/checkpoint-restore/criu/security/advisories/GHSA-7ww7-53q2-wrwx
---
 pkgs/by-name/cr/criu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/criu/package.nix b/pkgs/by-name/cr/criu/package.nix
index 57231ec6164a..9c6758912e23 100644
--- a/pkgs/by-name/cr/criu/package.nix
+++ b/pkgs/by-name/cr/criu/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "criu";
-  version = "4.3";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "checkpoint-restore";
     repo = "criu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+wh5rAgp0TmYxSCL9UPrTwVCLMUEogRn8cTaiNJeH28=";
+    hash = "sha256-u26Uzz50nTkSDn3QK+I8qhzt8Wo+sGvkJ1R6/+ggj3M=";
   };
 
   enableParallelBuilding = true;
