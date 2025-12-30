From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpac-unstable: 2.4.0-unstable-2025-12-23 -> 2.4.0-unstable-2026-01-30
Date: Tue, 30 Dec 2025 14:49:46 +0000
Message-ID: <475328.patch.1d64d785ba31@nixpkgs.nixlore.dev>
In-Reply-To: <475328@nixpkgs.nixlore.dev>
References: <475328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475328/commits/1d64d785ba31b6efe253e97aff09d9e4f40e20aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index e4ea8996db4d..1d81bea2e4cf 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -64,12 +64,12 @@ let
     };
   };
   unstable = {
-    version = "2.4.0-unstable-2025-12-23";
+    version = "2.4.0-unstable-2026-01-30";
     src = fetchFromGitHub {
       owner = "gpac";
       repo = "gpac";
-      rev = "035540740e7a9901cd5f5b08ff5df4f31ac28ec2";
-      hash = "sha256-CAP6NYSU+ctjl9BMD22rybNcWVm3eAVDAiZKfp8/xDc=";
+      rev = "2166130136223373dad2ef3fb72e4cbd129cb468";
+      hash = "sha256-Iw4UAKjFnV+NiG77VOfHUHPle5+YAIavtGmtrD3Uebw=";
     };
     updateScript = unstableGitUpdater {
       tagFormat = "v*";
