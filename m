From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reticulum-go: 1.1.1 -> 1.4.2
Date: Tue, 10 Nov 2026 07:04:27 +0000
Message-ID: <585955.patch.98b897c79825@nixpkgs.nixlore.dev>
In-Reply-To: <585955@nixpkgs.nixlore.dev>
References: <585955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585955/commits/98b897c79825e2118d9a92cc3709679e62eb9df1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Quad4-Software/Reticulum-Go/compare/v1.1.1...v1.4.2

Changelog: https://github.com/Quad4-Software/Reticulum-Go/releases/tag/v1.4.2
---
 pkgs/by-name/re/reticulum-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reticulum-go/package.nix b/pkgs/by-name/re/reticulum-go/package.nix
index adfe855a5f56..52c07094ef2c 100644
--- a/pkgs/by-name/re/reticulum-go/package.nix
+++ b/pkgs/by-name/re/reticulum-go/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "reticulum-go";
-  version = "1.1.1";
+  version = "1.4.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Quad4-Software";
     repo = "Reticulum-Go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YNEVf8nmqEE3jN37jS+oKwcvFKzIe8afr/tBrZPjGRQ=";
+    hash = "sha256-fIa+LSm5W02DvLQUYtCfXlaIpsTcZVPANqYcc1oMeDE=";
   };
 
   vendorHash = null;
