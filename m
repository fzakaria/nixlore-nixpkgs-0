From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zsh-fzf-history-search: 0-unstable-2024-05-15 -> 0-unstable-2025-11-08
Date: Sun, 14 Dec 2025 21:06:00 +0000
Message-ID: <470843.patch.3037afe17f6d@nixpkgs.nixlore.dev>
In-Reply-To: <470843@nixpkgs.nixlore.dev>
References: <470843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470843/commits/3037afe17f6d2be617c1f4ac10539df35c7a6f1b
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-fzf-history-search/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-fzf-history-search/package.nix b/pkgs/by-name/zs/zsh-fzf-history-search/package.nix
index bbc0998c9ab7..ae3b485254c8 100644
--- a/pkgs/by-name/zs/zsh-fzf-history-search/package.nix
+++ b/pkgs/by-name/zs/zsh-fzf-history-search/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "zsh-fzf-history-search";
-  version = "0-unstable-2024-05-15";
+  version = "0-unstable-2025-11-08";
 
   src = fetchFromGitHub {
     owner = "joshskidmore";
     repo = "zsh-fzf-history-search";
-    rev = "d5a9730b5b4cb0b39959f7f1044f9c52743832ba";
-    hash = "sha256-tQqIlkgIWPEdomofPlmWNEz/oNFA1qasILk4R5RWobY=";
+    rev = "35df458f7d9478fa88c74af762dcd296cdfd485d";
+    hash = "sha256-6UWmfFQ9JVyg653bPQCB5M4jJAJO+V85rU7zP4cs1VI=";
   };
 
   dontConfigure = true;
