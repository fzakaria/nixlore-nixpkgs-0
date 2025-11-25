From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell: use nixpkgs-reviewFull
Date: Tue, 25 Nov 2025 20:55:07 +0000
Message-ID: <465059.patch.d9e292ca0e11@nixpkgs.nixlore.dev>
In-Reply-To: <465059@nixpkgs.nixlore.dev>
References: <465059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465059/commits/d9e292ca0e113d094ecc3b771343f966d922ac3f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-reviewFull includes some better defaults that may be more
friendly to users.

Link: https://github.com/NixOS/nixpkgs/issues/426408#issuecomment-3577306662
Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 shell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/shell.nix b/shell.nix
index b239adde821b..4d8043f431b5 100644
--- a/shell.nix
+++ b/shell.nix
@@ -34,7 +34,7 @@ curPkgs
   packages = with pkgs; [
     # Helper to review Nixpkgs PRs
     # See CONTRIBUTING.md
-    nixpkgs-review
+    nixpkgs-reviewFull
     # Command-line utility for working with GitHub
     # Used by nixpkgs-review to fetch eval results
     gh
