From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.3-unstable-2025-06-04 -> 1.9.3-unstable-2025-08-03
Date: Tue, 05 Aug 2025 17:21:21 +0000
Message-ID: <431228.patch.c19c7ab0dacd@nixpkgs.nixlore.dev>
In-Reply-To: <431228@nixpkgs.nixlore.dev>
References: <431228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431228/commits/c19c7ab0dacd6d5094fe6640d25818cca532f710
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index b472415089c4..98906ddbe0ca 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.3-unstable-2025-06-04";
+  version = "1.9.3-unstable-2025-08-03";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ranger";
     repo = "ranger";
-    rev = "7e38143eaa91c82bed8f309aa167b1e6f2607576";
-    hash = "sha256-O0DjecncpN+Bv8Ng+keuvU9iVtWAV4a50p959pMvkww=";
+    rev = "760fb03dccdfaeb2e08f3a7f4f867f913af2d74f";
+    hash = "sha256-lnnJz4/xtJZhxOPfJqZq/o7ke9DpaLCcr5dh2M2AbGg=";
   };
 
   LC_ALL = "en_US.UTF-8";
