From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.huum: 0.8.3 -> 0.8.4
Date: Thu, 05 Nov 2026 17:09:15 +0000
Message-ID: <583688.patch.30f772b82aa9@nixpkgs.nixlore.dev>
In-Reply-To: <583688@nixpkgs.nixlore.dev>
References: <583688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583688/commits/30f772b82aa99ec90ada37ecefeaa7ae3f7981e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huum/default.nix b/pkgs/development/python-modules/huum/default.nix
index e39c743d82db..1f49351d2c04 100644
--- a/pkgs/development/python-modules/huum/default.nix
+++ b/pkgs/development/python-modules/huum/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huum";
-  version = "0.8.3";
+  version = "0.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frwickst";
     repo = "pyhuum";
     tag = finalAttrs.version;
-    hash = "sha256-f3ijcH9eou1upzBfvXNzrswFVoegSx81JxtlYVSnS6Q=";
+    hash = "sha256-dwHEgqPzqOmn3owzX6deRRSjDNcrjn/cnW9B+HjFdGM=";
   };
 
   build-system = [ poetry-core ];
