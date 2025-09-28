From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] wip
Date: Sun, 28 Sep 2025 16:08:06 +0000
Message-ID: <446934.patch.f4079481c674@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/f4079481c6742385db5e1b3b0dc0d0dbf7e9537d
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57a9b0966e50..89fcb05c982c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12035,6 +12035,8 @@ self: super: with self; {
 
   pony = callPackage ../development/python-modules/pony { };
 
+  ponytail = callPackage ../development/python-modules/ponytail { };
+
   ponywhoosh = callPackage ../development/python-modules/ponywhoosh { };
 
   pooch = callPackage ../development/python-modules/pooch { };
