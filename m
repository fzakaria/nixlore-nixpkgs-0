From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyopenweathermap: remove stale comment
Date: Thu, 22 Oct 2026 16:31:32 +0000
Message-ID: <577443.patch.71cd60e61f85@nixpkgs.nixlore.dev>
In-Reply-To: <577443@nixpkgs.nixlore.dev>
References: <577443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577443/commits/71cd60e61f85cea8b1a41df4da117590ed007ee1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopenweathermap/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyopenweathermap/default.nix b/pkgs/development/python-modules/pyopenweathermap/default.nix
index fd86cf1c11d1..ca00b846edb8 100644
--- a/pkgs/development/python-modules/pyopenweathermap/default.nix
+++ b/pkgs/development/python-modules/pyopenweathermap/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "freekode";
     repo = "pyopenweathermap";
-    # https://github.com/freekode/pyopenweathermap/issues/2
     tag = "v${finalAttrs.version}";
     hash = "sha256-RdzIfiCFMPmaX6tV66JGDELzaHDIYoZBsMKlEfjZWoI=";
   };
