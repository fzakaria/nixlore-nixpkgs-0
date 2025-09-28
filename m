From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] wip
Date: Sun, 28 Sep 2025 16:08:09 +0000
Message-ID: <446934.patch.08072117b6d7@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/08072117b6d79cd68279461e075b4ebc938104f0
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ponytail/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ponytail/default.nix b/pkgs/development/python-modules/ponytail/default.nix
index 0f5738d0d4d4..1c239dd21235 100644
--- a/pkgs/development/python-modules/ponytail/default.nix
+++ b/pkgs/development/python-modules/ponytail/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
     rev = "9dd3bda1816de216219232b8f6baec9f2d423ec6";
     hash = "sha256-0DvrYN/UP7SFNcVeh+3nuBUumiizFS+TAjFApu1oIIM=";
   };
+  sourceRoot = "${src.name}/ponytail";
 
   patchPhase = ''
     echo '
