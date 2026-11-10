From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost-desktop: 6.3.1 -> 6.3.2
Date: Tue, 10 Nov 2026 00:59:01 +0000
Message-ID: <585821.patch.5bbb3061e4c3@nixpkgs.nixlore.dev>
In-Reply-To: <585821@nixpkgs.nixlore.dev>
References: <585821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585821/commits/5bbb3061e4c36f1d38ba9ef3e9de553331f7b703
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 8bfafab8d891..79ff95a4ae28 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -17,16 +17,16 @@ in
 
 buildNpmPackage rec {
   pname = "mattermost-desktop";
-  version = "6.3.1";
+  version = "6.3.2";
 
   src = fetchFromGitHub {
     owner = "mattermost";
     repo = "desktop";
     tag = "v${version}";
-    hash = "sha256-CkSV0zKWz60qGrYpdhzyBU5CqjrvQba1B9vQZtyuEAw=";
+    hash = "sha256-mrV0rQWgJNGEBw0FTFcfMrgh96FHo1WnLB8l3UGIoH8=";
   };
 
-  npmDepsHash = "sha256-wZTKNb2nIRlMDkIt4lQHCf98lk7MhblKSA0gNjvJDO8=";
+  npmDepsHash = "sha256-2Uv0VMMkTVZRMyTvbk0Y6XpeHYddx0Ypt6rgaiwbLL4=";
   npmBuildScript = "build-prod";
   makeCacheWritable = true;
 
