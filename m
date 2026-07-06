From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-app2: 2.5.2 -> 2.7.1
Date: Mon, 06 Jul 2026 17:51:58 +0000
Message-ID: <539029.patch.fc0702a20a24@nixpkgs.nixlore.dev>
In-Reply-To: <539029@nixpkgs.nixlore.dev>
References: <539029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539029/commits/fc0702a20a24cf881bbfc82452cf9c52ff75c580
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrokey-app2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
index 6dc5284cfe4b..70d9133574fe 100644
--- a/pkgs/by-name/ni/nitrokey-app2/package.nix
+++ b/pkgs/by-name/ni/nitrokey-app2/package.nix
@@ -17,14 +17,14 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "nitrokey-app2";
-  version = "2.5.2";
+  version = "2.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-app2";
     tag = "v${version}";
-    hash = "sha256-HkGdu8A8xpZheO+2NcKkTPXZGln28CnhRQzdpwRUlRE=";
+    hash = "sha256-Q6OWQ1Sb2qM72MYZy85XqcWEbD32sfvgluAaLyDzAEc=";
   };
 
   nativeBuildInputs = [
