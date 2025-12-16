From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/50] python3Packages.geometric: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:19:56 +0000
Message-ID: <471221.patch.3fcba5768ff6@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/3fcba5768ff638329375292f44ceb230cd383146
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geometric/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/geometric/default.nix b/pkgs/development/python-modules/geometric/default.nix
index fad9b76079c7..470518012ee3 100644
--- a/pkgs/development/python-modules/geometric/default.nix
+++ b/pkgs/development/python-modules/geometric/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "leeping";
     repo = "geomeTRIC";
     tag = version;
-    hash = "sha256-hxNzyuupktUWDzZXXJNsVoC6m/kyE1fbfY5K6LiO+x0=";
+    hash = "sha256-+eZWqBmX3c1/NqeEL62E09zPp6GeKxImD8E7uo6a85o=";
   };
 
   propagatedBuildInputs = [
