From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno: pin nodejs version to nodejs_22
Date: Wed, 31 Dec 2025 12:56:41 +0000
Message-ID: <475593.patch.6fc8f133319b@nixpkgs.nixlore.dev>
In-Reply-To: <475593@nixpkgs.nixlore.dev>
References: <475593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475593/commits/6fc8f133319b073d1504c602b23c20cb8a41a376
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 3b6125b61ebb..14c1bd52bb54 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   buildNpmPackage,
   nix-update-script,
+  nodejs_22,
   electron,
   makeWrapper,
   copyDesktopItems,
@@ -33,6 +34,8 @@ buildNpmPackage rec {
     '';
   };
 
+  nodejs = nodejs_22;
+
   npmDepsHash = "sha256-CXXXyDaaoAoZhUo1YNP3PUEGzlmIaDnA+JhrCqBY1H4=";
   npmFlags = [ "--legacy-peer-deps" ];
 
