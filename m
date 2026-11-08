From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/59] android-tv-remote: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:10 +0000
Message-ID: <584769.patch.428f5062fa3a@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/428f5062fa3a43ac50e79ff85ad9656b51ebdfe3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-tv-remote/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/an/android-tv-remote/package.nix b/pkgs/by-name/an/android-tv-remote/package.nix
index 0b42ea86ae2e..e6015efccc86 100644
--- a/pkgs/by-name/an/android-tv-remote/package.nix
+++ b/pkgs/by-name/an/android-tv-remote/package.nix
@@ -21,8 +21,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-oGSDMGpOvIt1NFBx6g1dLtoCJBBQi+3Yl7g+XvIcRn8=";
   };
 
-  __structuredAttrs = true;
-
   scrcpy-server = fetchurl {
     url = "https://github.com/Genymobile/scrcpy/releases/download/v3.1/scrcpy-server-v3.1";
     hash = "sha256-lY8JRKYvI7HzOhbp6xSETBoEuILKF1pzjBbSPLIrhsA=";
