From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionprobe: 1.4.0 -> 1.4.1
Date: Mon, 27 Oct 2025 15:35:18 +0000
Message-ID: <456229.patch.7a1ace52251e@nixpkgs.nixlore.dev>
In-Reply-To: <456229@nixpkgs.nixlore.dev>
References: <456229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456229/commits/7a1ace52251ed62c153d5998c050ea5afd4ff0f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onionprobe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onionprobe/package.nix b/pkgs/by-name/on/onionprobe/package.nix
index 9481ac247586..11a71b62bd4f 100644
--- a/pkgs/by-name/on/onionprobe/package.nix
+++ b/pkgs/by-name/on/onionprobe/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "onionprobe";
-  version = "1.4.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-rjExMm1mkoeRiv+aNuC6Ieo0/X5sbsjuSiAHcnQxjFo=";
+    sha256 = "sha256-RcEsiYKeNEQil0qp1WzGU9HiCi8iXnPuGK65lcpHor4=";
   };
 
   build-system = with python3Packages; [
