From: "acxtrilla" <cazz9584@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixmon: init at 0.1.0
Date: Mon, 05 Jan 2026 01:56:51 +0000
Message-ID: <477014.patch.1fd34856b0b7@nixpkgs.nixlore.dev>
In-Reply-To: <477014@nixpkgs.nixlore.dev>
References: <477014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477014/commits/1fd34856b0b7095054f252fb8ed94982b9e23e14
X-GitHub-Login: 0xatrilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixmon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixmon/package.nix b/pkgs/by-name/ni/nixmon/package.nix
index 83b29924a89e..f2b34ee2bb6c 100644
--- a/pkgs/by-name/ni/nixmon/package.nix
+++ b/pkgs/by-name/ni/nixmon/package.nix
@@ -55,7 +55,7 @@ in stdenv.mkDerivation rec {
     owner = "0xatrilla";
     repo = "nixtop";
     rev = "main"; # Using main branch - update to "v${version}" when tag is created
-    hash = "sha256-vgeUgD2SSnxWn2rrmnKwxLX4uYXT1+BoQVfyp1jP6U0="; # Hash from nixtop repo (update if repo is renamed to nixmon)
+    hash = "sha256-CHNwgeFt4MTCkBsiKkivOICLLEM48+R3zq1JDWvzqHk"; # Hash from nixtop repo (update if repo is renamed to nixmon)
     # Alternative: use fetchFromGitHub with a specific commit
     # rev = "abc123...";
     # hash = "sha256-...";
@@ -379,9 +379,9 @@ CSV_EOF
       - Mouse support for scrolling
       - Keyboard shortcuts for navigation
     '';
-    homepage = "https://github.com/0xatrilla/nixtop";
+    homepage = "https://github.com/yourusername/nixmon";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ _0xatrilla ];
     platforms = platforms.unix;
     mainProgram = "nixmon";
   };
