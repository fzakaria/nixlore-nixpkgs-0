From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt: modernize
Date: Fri, 21 Aug 2026 00:40:50 +0000
Message-ID: <554875.patch.867aea2a9bc6@nixpkgs.nixlore.dev>
In-Reply-To: <554875@nixpkgs.nixlore.dev>
References: <554875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554875/commits/867aea2a9bc63b23d629df402783f286abf62639
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/te/terragrunt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index f1869b4e387e..a3e2b6f11a22 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "terragrunt";
   version = "1.1.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
