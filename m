From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] i3altlayout: enable __structuredAttrs
Date: Sun, 14 Jun 2026 20:06:43 +0000
Message-ID: <531773.patch.ce09d2c37e1f@nixpkgs.nixlore.dev>
In-Reply-To: <531773@nixpkgs.nixlore.dev>
References: <531773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531773/commits/ce09d2c37e1fef9fa524779cee86d8f712732432
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3altlayout/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/i3/i3altlayout/package.nix b/pkgs/by-name/i3/i3altlayout/package.nix
index d9af049b0a53..7904c5dcab61 100644
--- a/pkgs/by-name/i3/i3altlayout/package.nix
+++ b/pkgs/by-name/i3/i3altlayout/package.nix
@@ -9,6 +9,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.3";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-DhOYeSCxKthr2fEMGMBXjUYeCJjj6AV4d05So4eDF8A=";
