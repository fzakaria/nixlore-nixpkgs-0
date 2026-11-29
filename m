From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inotify-tools: 4.26.287 -> 4.26.291
Date: Sun, 29 Nov 2026 22:00:50 +0000
Message-ID: <595251.patch.b4a1cbe281ec@nixpkgs.nixlore.dev>
In-Reply-To: <595251@nixpkgs.nixlore.dev>
References: <595251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595251/commits/b4a1cbe281ec0df12f7859a449e928bdd27f9e47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inotify-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inotify-tools/package.nix b/pkgs/by-name/in/inotify-tools/package.nix
index 61c5ea2a1744..8a0224acfdb6 100644
--- a/pkgs/by-name/in/inotify-tools/package.nix
+++ b/pkgs/by-name/in/inotify-tools/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inotify-tools";
-  version = "4.26.287";
+  version = "4.26.291";
 
   src = fetchFromGitHub {
     repo = "inotify-tools";
     owner = "inotify-tools";
     rev = finalAttrs.version;
-    hash = "sha256-nO5dDURftIWpvdE6XCLwCI3gKL+lY/x/efOyGRLmYgE=";
+    hash = "sha256-NOKhLQJiWsV+o7UxNpaDGXH9B1nxei5J/Ho4v1Wfr78=";
   };
 
   cargoHash = "sha256-KPbnEx2QmHBHMpwrT6MJkjfKldWqEEfiLDiHlbiGMD4=";
