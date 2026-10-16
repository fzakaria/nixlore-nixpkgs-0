From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-lc: add whispersofthedawn as maintainer
Date: Fri, 16 Oct 2026 18:09:02 +0000
Message-ID: <574925.patch.b728b307f05c@nixpkgs.nixlore.dev>
In-Reply-To: <574925@nixpkgs.nixlore.dev>
References: <574925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574925/commits/b728b307f05cd340c8dac94656be644e9f640b78
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index fa6fd6a52b20..5af6b593c15e 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -95,7 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
         isc
       ];
     mainProgram = "bssl";
-    maintainers = [ lib.maintainers.theoparis ];
+    maintainers = with lib.maintainers; [
+      theoparis
+      whispersofthedawn
+    ];
     pkgConfigModules = [
       "aws-lc"
       "libcrypto"
