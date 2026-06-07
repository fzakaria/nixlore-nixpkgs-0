From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.clean-fid: modernize
Date: Sun, 07 Jun 2026 07:53:13 +0000
Message-ID: <529051.patch.8724b8cd53b3@nixpkgs.nixlore.dev>
In-Reply-To: <529051@nixpkgs.nixlore.dev>
References: <529051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529051/commits/8724b8cd53b3f8ef3e7ed1e5969efb144c9b4195
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clean-fid/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/clean-fid/default.nix b/pkgs/development/python-modules/clean-fid/default.nix
index 7a856f935877..ececc55ddfa5 100644
--- a/pkgs/development/python-modules/clean-fid/default.nix
+++ b/pkgs/development/python-modules/clean-fid/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage {
   version = "0.1.35";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "GaParmar";
     repo = "clean-fid";
