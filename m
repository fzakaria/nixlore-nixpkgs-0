From: "Mica" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/python-modules/psdtags/default.nix
Date: Tue, 10 Mar 2026 01:33:31 +0000
Message-ID: <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
In-Reply-To: <498415@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415/commits/524ff2f7c6e0ea1a0aa7f6aa245626b2ea245518
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/psdtags/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/psdtags/default.nix b/pkgs/development/python-modules/psdtags/default.nix
index 2dd7778bb9cf..dbb7d0088839 100644
--- a/pkgs/development/python-modules/psdtags/default.nix
+++ b/pkgs/development/python-modules/psdtags/default.nix
@@ -35,6 +35,9 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  # has no tests
+  doCheck = false;
+
   pythonImportsCheck = [
     "psdtags"
   ];
