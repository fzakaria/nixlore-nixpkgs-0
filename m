From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] precice-config-visualizer: unstable-2022-02-23 -> 2.0.0
Date: Mon, 01 Sep 2025 04:31:02 +0000
Message-ID: <439065.patch.88944ca885ce@nixpkgs.nixlore.dev>
In-Reply-To: <439065@nixpkgs.nixlore.dev>
References: <439065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439065/commits/88944ca885cee74eee98856a8b593f2988ff24bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/precice-config-visualizer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/precice-config-visualizer/package.nix b/pkgs/by-name/pr/precice-config-visualizer/package.nix
index 7fda6b45eaa6..551ddbd74806 100644
--- a/pkgs/by-name/pr/precice-config-visualizer/package.nix
+++ b/pkgs/by-name/pr/precice-config-visualizer/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "config-visualizer";
-  version = "unstable-2022-02-23";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
