From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tailscale: 0.8.0 -> 1.0.0
Date: Sat, 10 Oct 2026 14:10:18 +0000
Message-ID: <572502.patch.84eccd191693@nixpkgs.nixlore.dev>
In-Reply-To: <572502@nixpkgs.nixlore.dev>
References: <572502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572502/commits/84eccd191693d34d95ccee3a4e39a5ae50883d65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tailscale/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tailscale/default.nix b/pkgs/development/python-modules/tailscale/default.nix
index 0d152e6608f6..dc4504a9abac 100644
--- a/pkgs/development/python-modules/tailscale/default.nix
+++ b/pkgs/development/python-modules/tailscale/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "tailscale";
-  version = "0.8.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-tailscale";
     tag = "v${version}";
-    hash = "sha256-Lvtx3/tYJO8qCQhVjJTV0qu064duH7MI+A+a+pdeoHI=";
+    hash = "sha256-vGvbAzwB2QepU2RIrNvJxMGvScCQrFe1dyzFmI3/7Tk=";
   };
 
   postPatch = ''
