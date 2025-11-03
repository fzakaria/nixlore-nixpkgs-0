From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pylama: remove name from fetchFromGitHub
Date: Mon, 03 Nov 2025 21:32:30 +0000
Message-ID: <458254.patch.af27d49eeaf9@nixpkgs.nixlore.dev>
In-Reply-To: <458254@nixpkgs.nixlore.dev>
References: <458254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458254/commits/af27d49eeaf989df9c309f210013f1338fc2201d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylama/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index 39b5657819ad..fb256d2e8b49 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -24,7 +24,6 @@ let
     format = "setuptools";
 
     src = fetchFromGitHub {
-      name = "${pname}-${version}-source";
       owner = "klen";
       repo = "pylama";
       rev = version;
