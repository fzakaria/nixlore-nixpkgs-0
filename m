From: "WheelsForReals" <WheelsForReals@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] parallel-launcher.parallel-n64-core: 2.24.1 -> 2.27.1
Date: Fri, 17 Oct 2025 03:18:23 +0000
Message-ID: <452803.patch.6eec4125d637@nixpkgs.nixlore.dev>
In-Reply-To: <452803@nixpkgs.nixlore.dev>
References: <452803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452803/commits/6eec4125d6375fbed1baf32972689cd43f1505a3
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix b/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
index 1bcae54e051a..f81dfd342310 100644
--- a/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
+++ b/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
@@ -15,13 +15,13 @@ in
 # Based on the libretro parallel-n64 derivation with slight tweaks
 libretro.mkLibretroCore (finalAttrs: {
   core = "parallel-n64-next";
-  version = "2.24.1";
+  version = "2.27.1";
 
   src = fetchFromGitLab {
     owner = "parallel-launcher";
     repo = "parallel-n64";
     tag = reformatVersion finalAttrs.version;
-    hash = "sha256-BeeKX78zozxx72cmJ3HI0nH/STvkltMBZs2+mb4ukM0=";
+    hash = "sha256-u4F6CbC1NEU3OWtcqMIi/teX+SS4Jq9v5M2qc9z5bXg=";
   };
 
   extraNativeBuildInputs = [
