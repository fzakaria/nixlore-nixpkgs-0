From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] leetcode-cli: 0.5.0 -> 0.5.4
Date: Mon, 06 Jul 2026 09:11:56 +0000
Message-ID: <538915.patch.76dead3b07ce@nixpkgs.nixlore.dev>
In-Reply-To: <538915@nixpkgs.nixlore.dev>
References: <538915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538915/commits/76dead3b07cef729326b4660cb13de1eb5796820
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/clearloop/leetcode-cli/compare/v0.5.0...v0.5.4

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/le/leetcode-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leetcode-cli/package.nix b/pkgs/by-name/le/leetcode-cli/package.nix
index 6802aa2354b1..6fdba827b305 100644
--- a/pkgs/by-name/le/leetcode-cli/package.nix
+++ b/pkgs/by-name/le/leetcode-cli/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leetcode-cli";
-  version = "0.5.0";
+  version = "0.5.4";
 
   src = fetchFromGitHub {
     owner = "clearloop";
     repo = "leetcode-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h3mCZzif+Uzv3bsEb9I24txrx1BHkc5I86gWcwDHsOc=";
+    hash = "sha256-Qg4Sd3tcyOZsPl++/Y6qU2tTCzJ4nL062kJn6gSMygI=";
   };
 
-  cargoHash = "sha256-8bHpNckEsJ4VWlmEaDTeMW+Txi9SQh30lK5CKKperC8=";
+  cargoHash = "sha256-bbwyuFY3i/pcWBJjaKIZf2zHEkp4raZp7i5cWZtS9w8=";
 
   nativeBuildInputs = [
     installShellFiles
