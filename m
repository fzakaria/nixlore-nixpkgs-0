From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starkiller: 3.1.0 -> 3.2.0
Date: Mon, 15 Dec 2025 04:58:42 +0000
Message-ID: <470925.patch.33866541a96d@nixpkgs.nixlore.dev>
In-Reply-To: <470925@nixpkgs.nixlore.dev>
References: <470925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470925/commits/33866541a96de23a5448c010a1d6580f8d870689
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starkiller/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/starkiller/package.nix b/pkgs/by-name/st/starkiller/package.nix
index 203c32764088..108393a28fa7 100644
--- a/pkgs/by-name/st/starkiller/package.nix
+++ b/pkgs/by-name/st/starkiller/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "starkiller";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "bc-security";
     repo = "starkiller";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KjEHbRhbXY57886uziRzUoA/MzK6QZx7/b1lrmIKsWc=";
+    hash = "sha256-sUrbM0uq6wmGEF++K869AQtwgTlCxKe6r9XPlYMicU8=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
