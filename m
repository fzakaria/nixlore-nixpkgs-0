From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beatprints: 1.1.4 -> 1.1.5
Date: Sat, 30 Aug 2025 22:49:24 +0000
Message-ID: <438744.patch.556db7289dd6@nixpkgs.nixlore.dev>
In-Reply-To: <438744@nixpkgs.nixlore.dev>
References: <438744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438744/commits/556db7289dd634bbe06fd01622f2b64664ba6cf9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beatprints/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beatprints/package.nix b/pkgs/by-name/be/beatprints/package.nix
index 2e58e86b7c8b..4a47bb8085dc 100644
--- a/pkgs/by-name/be/beatprints/package.nix
+++ b/pkgs/by-name/be/beatprints/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "BeatPrints";
-  version = "1.1.4";
+  version = "1.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TrueMyst";
     repo = "BeatPrints";
     rev = "v${version}";
-    hash = "sha256-HtYPEnHbJarSC3P337l3IGagk62FgEohSAVyv6PBnIs=";
+    hash = "sha256-7h2MbU6wPqcRhWijdMyd7sTf3UVNCX+5JUNytKr5/EM=";
   };
 
   build-system = with python3Packages; [
