From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtrtr: add stepbrobd to maintainer
Date: Thu, 13 Aug 2026 12:02:49 +0000
Message-ID: <552267.patch.463942109d39@nixpkgs.nixlore.dev>
In-Reply-To: <552267@nixpkgs.nixlore.dev>
References: <552267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552267/commits/463942109d390b06781b5a1a34510710eb5db815
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtrtr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtrtr/package.nix b/pkgs/by-name/rt/rtrtr/package.nix
index 91d9a15957af..f642aaf4bfd4 100644
--- a/pkgs/by-name/rt/rtrtr/package.nix
+++ b/pkgs/by-name/rt/rtrtr/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/NLnetLabs/rtrtr";
     changelog = "https://github.com/NLnetLabs/rtrtr/blob/v${finalAttrs.version}/Changelog.md";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ stepbrobd ];
     mainProgram = "rtrtr";
   };
 })
