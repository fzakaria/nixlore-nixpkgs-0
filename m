From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goshs: 2.1.7 -> 2.1.8
Date: Tue, 24 Nov 2026 14:36:18 +0000
Message-ID: <592598.patch.ebc57cd73b74@nixpkgs.nixlore.dev>
In-Reply-To: <592598@nixpkgs.nixlore.dev>
References: <592598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592598/commits/ebc57cd73b742059c68f5244dfa1c8d6b22e23be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/goshs-labs/goshs/compare/v2.1.7...v2.1.8

Changelog: https://github.com/goshs-labs/goshs/releases/tag/v2.1.8
---
 pkgs/by-name/go/goshs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
index c67eee670808..df8bece50309 100644
--- a/pkgs/by-name/go/goshs/package.nix
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goshs";
-  version = "2.1.7";
+  version = "2.1.8";
 
   src = fetchFromGitHub {
     owner = "goshs-labs";
     repo = "goshs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RnpzlAH5wbes40FkCvDhzwbg6oaHbMkg2I/U7Lm9IFs=";
+    hash = "sha256-KUgP6uvFHbPPkeaNyG5A6EXZ42zTdze/xsJerCLMfWE=";
   };
 
-  vendorHash = "sha256-G8QG2h44d8IjhfDGTt8ObTXOzv9jnz8HHB/Ctr4wU8c=";
+  vendorHash = "sha256-5SRcZG8FRVrQKG0AduNB2cR9VQXiepaAR68sWpjP33A=";
 
   patches = [
     # No upstream fix yet; remove when updating to a release that uses goldmark 1.7.17 or later.
