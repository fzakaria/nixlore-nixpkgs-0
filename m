From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.shazamio: remove broken tag
Date: Wed, 12 Aug 2026 10:06:51 +0000
Message-ID: <551811.patch.323f732358a9@nixpkgs.nixlore.dev>
In-Reply-To: <551811@nixpkgs.nixlore.dev>
References: <551811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551811/commits/323f732358a9913c64787802556b964014eb000c
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shazamio/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/shazamio/default.nix b/pkgs/development/python-modules/shazamio/default.nix
index c0fd174068f2..3c52b4c910c3 100644
--- a/pkgs/development/python-modules/shazamio/default.nix
+++ b/pkgs/development/python-modules/shazamio/default.nix
@@ -62,7 +62,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/dotX12/ShazamIO/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
-    # https://github.com/shazamio/ShazamIO/issues/80
-    broken = lib.versionAtLeast pydantic.version "2";
   };
 }
