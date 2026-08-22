From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetro-tui: 3.6.1 -> 3.6.2
Date: Sat, 22 Aug 2026 02:59:37 +0000
Message-ID: <555277.patch.631882fd3666@nixpkgs.nixlore.dev>
In-Reply-To: <555277@nixpkgs.nixlore.dev>
References: <555277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555277/commits/631882fd36666f28a20c1420e0b80cd1d3dc9f51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetro-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
index 438034625972..a4f97c1410a3 100644
--- a/pkgs/by-name/te/tetro-tui/package.nix
+++ b/pkgs/by-name/te/tetro-tui/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tetro-tui";
-  version = "3.6.1";
+  version = "3.6.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Strophox";
     repo = "tetro-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i/d+i6E0ClMAAjC6zB9Lt26LYEcjvR01MCzGne2EXNQ=";
+    hash = "sha256-tlZYvk9PrdkuN8m+tu/sPrG88k9L58T/QDk2fLZmM34=";
   };
 
-  cargoHash = "sha256-LTHokF9T7nRvvzfQWSL9igTHmvV+w40Pm4z/i0y7goA=";
+  cargoHash = "sha256-AF5aerbBhBJ8Ommrq27GjSeGE/smTvVdEoXS1XLktRE=";
 
   nativeBuildInputs = [
     copyDesktopItems
