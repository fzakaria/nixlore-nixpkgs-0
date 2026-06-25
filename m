From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] unrar-wrapper: enable __structuredAttrs
Date: Thu, 25 Jun 2026 14:15:30 +0000
Message-ID: <535288.patch.24868ea8195d@nixpkgs.nixlore.dev>
In-Reply-To: <535288@nixpkgs.nixlore.dev>
References: <535288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535288/commits/24868ea8195df9da96d8782196dc749dda8fa7e2
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar-wrapper/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/un/unrar-wrapper/package.nix b/pkgs/by-name/un/unrar-wrapper/package.nix
index ce30ccb5a4e2..be377311d30c 100644
--- a/pkgs/by-name/un/unrar-wrapper/package.nix
+++ b/pkgs/by-name/un/unrar-wrapper/package.nix
@@ -10,6 +10,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.0.0";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "openSUSE";
     repo = "unrar_wrapper";
