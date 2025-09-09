From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-mapnik: 3.0.16-unstable-2024-02-22 -> 3.0.16
Date: Tue, 09 Sep 2025 17:15:08 +0000
Message-ID: <441519.patch.cf27218abf42@nixpkgs.nixlore.dev>
In-Reply-To: <441519@nixpkgs.nixlore.dev>
References: <441519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441519/commits/cf27218abf42ea7b58213a25e83ac43a6a74ca95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-mapnik/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index 5fd085781c54..e133a8ad5d81 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "python-mapnik";
-  version = "3.0.16-unstable-2024-02-22";
+  version = "3.0.16";
   pyproject = true;
 
   src = fetchFromGitHub {
