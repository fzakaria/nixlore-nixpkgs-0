From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/55] python3Packages.pynitrokey: drop raitobezarius from maintainers
Date: Fri, 12 Sep 2025 07:46:32 +0000
Message-ID: <442290.patch.c5cf2766c88e@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/c5cf2766c88e70a05d95ee92fad8b807e218faa2
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following behaviors that happened in
https://github.com/NixOS/nixpkgs/issues/438287.

I have no further interest in maintenance of the Nitrokey ecosystem in
nixpkgs.

Change-Id: I8d0e35189e68fd4fa67c151587922d7e14b53ab3
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/development/python-modules/pynitrokey/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
index 187d08594334..06ec6c673405 100644
--- a/pkgs/development/python-modules/pynitrokey/default.nix
+++ b/pkgs/development/python-modules/pynitrokey/default.nix
@@ -89,7 +89,6 @@ buildPythonPackage {
     ];
     maintainers = with maintainers; [
       frogamic
-      raitobezarius
     ];
     inherit mainProgram;
   };
