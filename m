From: "Phileas Lebada" <47661139+clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atuin: sort buildFeatures
Date: Sat, 04 Apr 2026 10:20:00 +0000
Message-ID: <506560.patch.9ac969d715d7@nixpkgs.nixlore.dev>
In-Reply-To: <506560@nixpkgs.nixlore.dev>
References: <506560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506560/commits/9ac969d715d749c4442e6696cf372c86b1c1bb68
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index fbe5ec0b89f1..2dc6b855210e 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -26,9 +26,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildNoDefaultFeatures = true;
   buildFeatures = [
     "client"
-    "sync"
     "clipboard"
     "daemon"
+    "sync"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
