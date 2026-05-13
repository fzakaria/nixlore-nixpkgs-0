From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.supabase: fix meta.description typo
Date: Wed, 13 May 2026 21:32:18 +0000
Message-ID: <519928.patch.617eac4cdc7f@nixpkgs.nixlore.dev>
In-Reply-To: <519928@nixpkgs.nixlore.dev>
References: <519928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519928/commits/617eac4cdc7f340aa41f0d82c1681785606ea89f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/supabase/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
index ea14a847e07d..6e7048fc8178 100644
--- a/pkgs/development/python-modules/supabase/default.nix
+++ b/pkgs/development/python-modules/supabase/default.nix
@@ -62,7 +62,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/supabase/supabase-py";
     license = lib.licenses.mit;
     changelog = "https://github.com/supabase/supabase-py/blob/v${finalAttrs.src.tag}/CHANGELOG.md";
-    description = "Supabas client for Python";
+    description = "Supabase client for Python";
     maintainers = with lib.maintainers; [
       siegema
       macbucheron
