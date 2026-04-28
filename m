From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.googletrans: Remove changelog URL from googletrans metadata
Date: Tue, 28 Apr 2026 07:45:20 +0000
Message-ID: <514345.patch.49b409e8ab9a@nixpkgs.nixlore.dev>
In-Reply-To: <514345@nixpkgs.nixlore.dev>
References: <514345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514345/commits/49b409e8ab9a0ddacfc0228c06e5cfa6afb7005a
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not provide a reliable changelog source for all versions.
It was exceptionally done for release 4.0.0 but no other since.
---
 pkgs/development/python-modules/googletrans/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/googletrans/default.nix b/pkgs/development/python-modules/googletrans/default.nix
index 596ae5dc7f60..1c372d054ef8 100644
--- a/pkgs/development/python-modules/googletrans/default.nix
+++ b/pkgs/development/python-modules/googletrans/default.nix
@@ -28,7 +28,6 @@ buildPythonPackage rec {
   meta = {
     description = "Library to interact with Google Translate API";
     homepage = "https://py-googletrans.readthedocs.io";
-    changelog = "https://github.com/ssut/py-googletrans/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ unode ];
     mainProgram = "translate";
