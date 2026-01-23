From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frogatto: set pname and version instead of name
Date: Fri, 23 Jan 2026 10:22:55 +0000
Message-ID: <483018.patch.fd5000a97ae9@nixpkgs.nixlore.dev>
In-Reply-To: <483018@nixpkgs.nixlore.dev>
References: <483018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483018/commits/fd5000a97ae9d28b18e2b39decb935167757bcef
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frogatto/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frogatto/package.nix b/pkgs/by-name/fr/frogatto/package.nix
index 206c0d519209..b7a98598c199 100644
--- a/pkgs/by-name/fr/frogatto/package.nix
+++ b/pkgs/by-name/fr/frogatto/package.nix
@@ -26,7 +26,8 @@ let
   inherit (data) version;
 in
 buildEnv {
-  name = "frogatto-${version}";
+  pname = "frogatto";
+  inherit version;
 
   nativeBuildInputs = [ makeWrapper ];
   paths = [
