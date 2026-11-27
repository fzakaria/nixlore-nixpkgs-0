From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.write-good: 0.4.1 -> 0.5.0
Date: Fri, 27 Nov 2026 20:48:39 +0000
Message-ID: <594338.patch.ec60678b38c7@nixpkgs.nixlore.dev>
In-Reply-To: <594338@nixpkgs.nixlore.dev>
References: <594338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594338/commits/ec60678b38c73b9600b6fbd59d65645f8c2aaa42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index dcc054691507..999afda83b8f 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -159,12 +159,12 @@ in
 
   write-good = buildStyle rec {
     name = "write-good";
-    version = "0.4.1";
+    version = "0.5.0";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "write-good";
       rev = "v${version}";
-      hash = "sha256-W/eHlXklAVlAnY8nLPi/SIKsg8UUnH8UkH99BDo5yKk=";
+      hash = "sha256-8Tz8F94ZrL8gGWkhWiUiWWNrPSmJghE6jBwguijskHk=";
     };
     meta = {
       description = "Vale-compatible implementation of the write-good linter";
