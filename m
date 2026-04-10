From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] giff: Add myself to maintainers
Date: Fri, 10 Apr 2026 15:15:34 +0000
Message-ID: <508644.patch.cdff05511e0d@nixpkgs.nixlore.dev>
In-Reply-To: <508644@nixpkgs.nixlore.dev>
References: <508644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508644/commits/cdff05511e0da0b2fc21204df4a7ef8f3b4db707
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/gi/giff/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/giff/package.nix b/pkgs/by-name/gi/giff/package.nix
index d81386a306b4..d473675a9bd9 100644
--- a/pkgs/by-name/gi/giff/package.nix
+++ b/pkgs/by-name/gi/giff/package.nix
@@ -29,7 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/bahdotsh/giff";
     changelog = "https://github.com/bahdotsh/giff/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kpbaks ];
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+      kpbaks
+    ];
     mainProgram = "giff";
   };
 })
