From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qtile: disable auto update
Date: Mon, 19 Jan 2026 23:02:09 +0000
Message-ID: <481787.patch.f3b9012c163f@nixpkgs.nixlore.dev>
In-Reply-To: <481787@nixpkgs.nixlore.dev>
References: <481787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481787/commits/f3b9012c163f2445624fbb9ea2325e4a3c64858f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 4ceebac894e4..8f059c4ecea5 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -39,6 +39,9 @@
 buildPythonPackage (finalAttrs: {
   pname = "qtile";
   version = "0.34.1";
+  # nixpkgs-update: no auto update
+  # should be updated alongside with `qtile-extras`
+
   pyproject = true;
 
   src = fetchFromGitHub {
