From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.xtmpl: 1.1.0 -> 1.2.0
Date: Thu, 13 Nov 2025 12:53:57 +0000
Message-ID: <461233.patch.e72d5a8ac183@nixpkgs.nixlore.dev>
In-Reply-To: <461233@nixpkgs.nixlore.dev>
References: <461233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461233/commits/e72d5a8ac183596541faff9a4cec34ecb03953bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/xtmpl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/xtmpl/default.nix b/pkgs/development/ocaml-modules/xtmpl/default.nix
index b6ba79499a6b..e8f03d29581b 100644
--- a/pkgs/development/ocaml-modules/xtmpl/default.nix
+++ b/pkgs/development/ocaml-modules/xtmpl/default.nix
@@ -11,13 +11,13 @@
 
 buildDunePackage rec {
   pname = "xtmpl";
-  version = "1.1.0";
+  version = "1.2.0";
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "zoggy";
     repo = "xtmpl";
     tag = version;
-    hash = "sha256-CgVbSjHuRp+5IZdfkxGzaBP8p7pQdXu6S/MMgiPMw3E=";
+    hash = "sha256-ShKUncmdh3U0zU9AymvO6Vz0c2XalPpgjHamriu0+hI=";
   };
 
   propagatedBuildInputs = [
