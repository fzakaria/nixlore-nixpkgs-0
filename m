From: "Stephen Stubbs" <stubbsstephen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] supabase-cli: 2.33.7 -> 2.33.9
Date: Fri, 08 Aug 2025 00:26:01 +0000
Message-ID: <431891.patch.a5de83d1a88c@nixpkgs.nixlore.dev>
In-Reply-To: <431891@nixpkgs.nixlore.dev>
References: <431891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431891/commits/a5de83d1a88c57cf6ab695b5bf173684298a1ec5
X-GitHub-Login: stephenstubbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supabase-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/supabase-cli/package.nix b/pkgs/by-name/su/supabase-cli/package.nix
index b38ad9fbc837..fa8cff0944f3 100644
--- a/pkgs/by-name/su/supabase-cli/package.nix
+++ b/pkgs/by-name/su/supabase-cli/package.nix
@@ -16,10 +16,10 @@ buildGoModule rec {
     owner = "supabase";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-djzeqSaDTAK8WR3y7hpDk6NpuGlGLMxLvgSTH1IvlWw=";
+    hash = "sha256-bH/ifvyeZ57GRBzqa9efMKBs5/6U5O10gwpOsDt1Mdc=";
   };
 
-  vendorHash = "sha256-sjF0NEea51CKPWuZZHsDVZDtQaYz/94qM5iYwPb3jNo=";
+  vendorHash = "sha256-8gqUlnfyQ41IRa65jBs8SO9bLIE+Rh0iypZt5Ll3wtg=";
 
   ldflags = [
     "-s"
