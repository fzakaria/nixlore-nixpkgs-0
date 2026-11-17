From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-google-weather-api: 0.0.10 -> 0.0.11
Date: Tue, 17 Nov 2026 09:01:02 +0000
Message-ID: <589409.patch.f7ea9456cfe9@nixpkgs.nixlore.dev>
In-Reply-To: <589409@nixpkgs.nixlore.dev>
References: <589409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589409/commits/f7ea9456cfe9c4bea5617448ba61d85f981cb3f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-google-weather-api/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-google-weather-api/default.nix b/pkgs/development/python-modules/python-google-weather-api/default.nix
index b673d54cf891..08c971b6ac6d 100644
--- a/pkgs/development/python-modules/python-google-weather-api/default.nix
+++ b/pkgs/development/python-modules/python-google-weather-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-google-weather-api";
-  version = "0.0.10";
+  version = "0.0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "python-google-weather-api";
     tag = "v${version}";
-    hash = "sha256-ypM6TLrDMfNnaOsL8bLT+E6J/Qxv53S9BPHsCy9qGik=";
+    hash = "sha256-jHM+t+pJSNERgByH1sA1ZMTD7GZVBCQYugyjl69kGvA=";
   };
 
   build-system = [ setuptools ];
