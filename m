From: "Luna Perroni" <lpchaim@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartcat: remove v prefix in meta.changelog
Date: Thu, 14 May 2026 15:44:52 +0000
Message-ID: <520130.patch.78520aa5744c@nixpkgs.nixlore.dev>
In-Reply-To: <520130@nixpkgs.nixlore.dev>
References: <520130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520130/commits/78520aa5744c73270252123b37c1be35f1544787
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartcat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartcat/package.nix b/pkgs/by-name/sm/smartcat/package.nix
index bfa3e826d0b2..7847794cdb53 100644
--- a/pkgs/by-name/sm/smartcat/package.nix
+++ b/pkgs/by-name/sm/smartcat/package.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Integrate large language models into the command line";
     homepage = "https://github.com/efugier/smartcat";
-    changelog = "https://github.com/efugier/smartcat/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/efugier/smartcat/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     mainProgram = "sc";
