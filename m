From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: remove unused argument defaults
Date: Wed, 10 Sep 2025 17:48:52 +0000
Message-ID: <441838.patch.de854a65f2ba@nixpkgs.nixlore.dev>
In-Reply-To: <441838@nixpkgs.nixlore.dev>
References: <441838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441838/commits/de854a65f2ba5e3385c0aa7615bc3eb10fb64c42
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 00ba03533e34..9d845c310290 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -19,7 +19,6 @@ lib.extendMkDerivation {
     {
       nativeBuildInputs ? [ ], # Native build inputs used for the derivation.
       passthru ? { },
-      patches ? [ ],
 
       # A function to override the `goModules` derivation.
       overrideModAttrs ? (finalAttrs: previousAttrs: { }),
