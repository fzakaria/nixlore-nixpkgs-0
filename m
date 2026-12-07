From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cc-switch-cli: add yiyu as maintainer
Date: Mon, 07 Dec 2026 18:46:17 +0000
Message-ID: <598884.patch.e99fd9c83f58@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884/commits/e99fd9c83f58ec2e2dd0d2ef471f6e317aa39616
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
index 651aa7790dc7..3ce15c1d6f71 100644
--- a/pkgs/by-name/cc/cc-switch-cli/package.nix
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -113,7 +113,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/SaladDay/cc-switch-cli";
     changelog = "https://github.com/SaladDay/cc-switch-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bryango ];
+    maintainers = with lib.maintainers; [
+      bryango
+      yiyu
+    ];
     mainProgram = "cc-switch";
     platforms = lib.platforms.unix;
   };
