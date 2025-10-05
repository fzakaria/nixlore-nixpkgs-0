From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] homer: 25.08.1 -> 25.09.1
Date: Sun, 05 Oct 2025 21:12:44 +0000
Message-ID: <448954.patch.c35234d77321@nixpkgs.nixlore.dev>
In-Reply-To: <448954@nixpkgs.nixlore.dev>
References: <448954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448954/commits/c35234d773211b91a89a2ff66e19b0de87ada103
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tag: https://github.com/bastienwirtz/homer/releases/tag/v25.09.1
diff: https://github.com/bastienwirtz/homer/compare/v25.08.1...v25.09.1
---
 pkgs/by-name/ho/homer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index 8d224aaa5b72..c73fbab75508 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -11,12 +11,12 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "homer";
-  version = "25.08.1";
+  version = "25.09.1";
   src = fetchFromGitHub {
     owner = "bastienwirtz";
     repo = "homer";
     rev = "v${version}";
-    hash = "sha256-DA2gdh6o67QDC4y+N5DVG0ktjt/ORNbycU/y2cUjUE0=";
+    hash = "sha256-MwDDnfp21MoQ9hh0+cjUo+sc+u69rx1K9ATbBB6RX78=";
   };
 
   pnpmDeps = pnpm_10.fetchDeps {
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation rec {
 
       ;
     fetcherVersion = 2;
-    hash = "sha256-y/4f/39NOVV46Eg3h7fw8K43/kUIBqtiokTRRlX7398=";
+    hash = "sha256-2cozIe70PGo1WRUeWrY8W1B6U2QYLbWYcwN5WllRwkg=";
   };
 
   nativeBuildInputs = [
