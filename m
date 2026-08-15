From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.skytemple-files: Disable nixpkgs-update auto-update
Date: Sat, 15 Aug 2026 13:20:32 +0000
Message-ID: <552980.patch.d4e5556f9b4d@nixpkgs.nixlore.dev>
In-Reply-To: <552980@nixpkgs.nixlore.dev>
References: <552980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552980/commits/d4e5556f9b4d2b06622f857346455bce3ae40561
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pmdsky-debug-py/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pmdsky-debug-py/default.nix b/pkgs/development/python-modules/pmdsky-debug-py/default.nix
index f4c65ec627d1..beb58bf495b6 100644
--- a/pkgs/development/python-modules/pmdsky-debug-py/default.nix
+++ b/pkgs/development/python-modules/pmdsky-debug-py/default.nix
@@ -12,6 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
   # SkyTemple specifically require this version. This is used when patching the binary,
   # and risk to be a bit problematic if using the latest version, given it doesn’t follow semver.
+  # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "SkyTemple";
