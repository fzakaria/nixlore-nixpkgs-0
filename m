From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg2: move setuptools to build-system
Date: Mon, 20 Oct 2025 02:55:13 +0000
Message-ID: <453690.patch.b8b9aa9e4d0b@nixpkgs.nixlore.dev>
In-Reply-To: <453690@nixpkgs.nixlore.dev>
References: <453690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453690/commits/b8b9aa9e4d0bcfc467d74186cc5a57ed9f39701c
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psycopg2/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
index d04c9c410792..026ddf281e48 100644
--- a/pkgs/development/python-modules/psycopg2/default.nix
+++ b/pkgs/development/python-modules/psycopg2/default.nix
@@ -44,6 +44,9 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     sphinxHook
     sphinx-better-theme
+  ];
+
+  build-system = [
     setuptools
   ];
 
