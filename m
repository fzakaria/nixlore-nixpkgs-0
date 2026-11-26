From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: 3.100.0 -> 3.100.1
Date: Thu, 26 Nov 2026 07:26:23 +0000
Message-ID: <593472.patch.53bd78184651@nixpkgs.nixlore.dev>
In-Reply-To: <593472@nixpkgs.nixlore.dev>
References: <593472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593472/commits/53bd78184651e7d6c5e63c98d598cef20126f49f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trufflehog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trufflehog/package.nix b/pkgs/by-name/tr/trufflehog/package.nix
index 35a20434a7b8..17bec705c9c5 100644
--- a/pkgs/by-name/tr/trufflehog/package.nix
+++ b/pkgs/by-name/tr/trufflehog/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trufflehog";
-  version = "3.100.0";
+  version = "3.100.1";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
     repo = "trufflehog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-65uloj51hl0lHVir+spKh18mQ3iN1WDDdPykWAGuGfA=";
+    hash = "sha256-z3J8QaCXWD4nGejm6BRpAJCtVK0H9n3MGro0VqTnfTA=";
   };
 
-  vendorHash = "sha256-feYddjf0JM9xGX0hVvzUOq6fzFKKvS9WuMmqPoLZ4rE=";
+  vendorHash = "sha256-B4ocfZFvRQIy3+Ve301HIbUFPSxdzvp+t/lSALc6gUU=";
 
   nativeBuildInputs = [ makeWrapper ];
 
