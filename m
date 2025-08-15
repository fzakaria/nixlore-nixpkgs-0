From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supabase-cli: fix version
Date: Fri, 15 Aug 2025 22:44:09 +0000
Message-ID: <434094.patch.3fa3c6b09d92@nixpkgs.nixlore.dev>
In-Reply-To: <434094@nixpkgs.nixlore.dev>
References: <434094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434094/commits/3fa3c6b09d92d652d450daa0d81217719da25df7
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supabase-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/supabase-cli/package.nix b/pkgs/by-name/su/supabase-cli/package.nix
index 28c8762b45ac..f4437154988d 100644
--- a/pkgs/by-name/su/supabase-cli/package.nix
+++ b/pkgs/by-name/su/supabase-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule rec {
   pname = "supabase-cli";
-  version = "2.23.7";
+  version = "2.33.9";
 
   src = fetchFromGitHub {
     owner = "supabase";
