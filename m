From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiosmb: remove disabled
Date: Sun, 04 Jan 2026 23:41:35 +0000
Message-ID: <476987.patch.5413c5af6704@nixpkgs.nixlore.dev>
In-Reply-To: <476987@nixpkgs.nixlore.dev>
References: <476987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476987/commits/5413c5af67048643e937adc5fdf24cffa15686e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosmb/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiosmb/default.nix b/pkgs/development/python-modules/aiosmb/default.nix
index 810a67357ed1..4034ca3e9713 100644
--- a/pkgs/development/python-modules/aiosmb/default.nix
+++ b/pkgs/development/python-modules/aiosmb/default.nix
@@ -9,7 +9,6 @@
   minikerberos,
   prompt-toolkit,
   pycryptodomex,
-  pythonOlder,
   setuptools,
   six,
   tqdm,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "0.4.14";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-So6u+sX7EOEIjrYejfWK/z/mH9bxHOcu/YpjF1VfAsM=";
