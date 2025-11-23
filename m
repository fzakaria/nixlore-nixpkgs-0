From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.entry-points-txt: 0.2.1 -> 0.3.0
Date: Sun, 23 Nov 2025 11:25:11 +0000
Message-ID: <464236.patch.3bfcd841cd12@nixpkgs.nixlore.dev>
In-Reply-To: <464236@nixpkgs.nixlore.dev>
References: <464236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464236/commits/3bfcd841cd121d94811a8ac9d7369fd86888d196
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/entry-points-txt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/entry-points-txt/default.nix b/pkgs/development/python-modules/entry-points-txt/default.nix
index 1d9287f13da9..b28aa65c810a 100644
--- a/pkgs/development/python-modules/entry-points-txt/default.nix
+++ b/pkgs/development/python-modules/entry-points-txt/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "entry-points-txt";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jwodder";
     repo = "entry-points-txt";
     tag = "v${version}";
-    hash = "sha256-hIUXxBJ0XSB4FrNZJdofJ1gTTncILNq9Xh+iAV1CD0s=";
+    hash = "sha256-8oGK7aIDgXkCLh/d38hWzfF367KhmggG2s820D2r/EA=";
   };
 
   nativeBuildInputs = [ hatchling ];
