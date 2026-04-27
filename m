From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynzbgetapi: remove broken changelog URL
Date: Mon, 27 Apr 2026 21:47:57 +0000
Message-ID: <514217.patch.f4899fe8cb10@nixpkgs.nixlore.dev>
In-Reply-To: <514217@nixpkgs.nixlore.dev>
References: <514217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514217/commits/f4899fe8cb10d42c1be8cf8d949ca1fa061ab752
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has not tagged or released 0.4.0 on GitHub (latest tag is
0.3.0, latest release is 0.2.0), so no changelog page exists for this
version.

See https://github.com/NixOS/nixpkgs/issues/514132
---
 pkgs/development/python-modules/pynzbgetapi/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynzbgetapi/default.nix b/pkgs/development/python-modules/pynzbgetapi/default.nix
index 6e4f05efa538..d32e939d657e 100644
--- a/pkgs/development/python-modules/pynzbgetapi/default.nix
+++ b/pkgs/development/python-modules/pynzbgetapi/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage rec {
   meta = {
     description = "Basic Python NZBGet API client";
     homepage = "https://github.com/voltron4lyfe/pynzbgetapi";
-    changelog = "https://github.com/voltron4lyfe/pynzbgetapi/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
