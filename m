From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: 0.0.21-unstable-2025-07-11 -> 0.0.20
Date: Fri, 10 Oct 2025 07:59:26 +0000
Message-ID: <450601.patch.41b8565d01dc@nixpkgs.nixlore.dev>
In-Reply-To: <450601@nixpkgs.nixlore.dev>
References: <450601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450601/commits/41b8565d01dc9dfd57b2125b0482ff19a6a90aa9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lenovo-legion/app.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
index afc1e5c3760e..4798a2e6ea15 100644
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/app.nix
@@ -8,7 +8,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.21-unstable-2025-07-11";
+  version = "0.0.20";
   format = "setuptools";
 
   src = fetchFromGitHub {
