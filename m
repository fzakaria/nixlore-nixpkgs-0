From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.write-good: 0.5.0 -> 0.5.1
Date: Mon, 07 Dec 2026 20:50:42 +0000
Message-ID: <598922.patch.3ef2edad49e1@nixpkgs.nixlore.dev>
In-Reply-To: <598922@nixpkgs.nixlore.dev>
References: <598922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598922/commits/3ef2edad49e11c6b71f022cedbc0e5b4e94501cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 25bcbf2d10d0..4045e311d6f2 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -159,12 +159,12 @@ in
 
   write-good = buildStyle rec {
     name = "write-good";
-    version = "0.5.0";
+    version = "0.5.1";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "write-good";
       rev = "v${version}";
-      hash = "sha256-8Tz8F94ZrL8gGWkhWiUiWWNrPSmJghE6jBwguijskHk=";
+      hash = "sha256-ae0cj1hzFdJ5ztBAMGGV9aKuwOFeW/Tv+1572ds5iGA=";
     };
     meta = {
       description = "Vale-compatible implementation of the write-good linter";
