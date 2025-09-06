From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gancio: 1.26.1 -> 1.27.0
Date: Sat, 06 Sep 2025 07:03:27 +0000
Message-ID: <440602.patch.7c6731fad63b@nixpkgs.nixlore.dev>
In-Reply-To: <440602@nixpkgs.nixlore.dev>
References: <440602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440602/commits/7c6731fad63bbded90a9725d76748e56b68789cd
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gancio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
index ba03edd9aad3..da7f500432d1 100644
--- a/pkgs/by-name/ga/gancio/package.nix
+++ b/pkgs/by-name/ga/gancio/package.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gancio";
-  version = "1.26.1";
+  version = "1.27.0";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "les";
     repo = "gancio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-i69sne2kkimAuwYZb0r7LfoVOdl8v4hN0s4PzgELOrk=";
+    hash = "sha256-fQ5CL8EV5d1Ai9cclyS/vEyWgpYgtlFaLu69SZpqvg8=";
   };
 
   offlineCache = fetchYarnDeps {
