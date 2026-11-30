From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxemoji: enable structuredAttrs
Date: Mon, 30 Nov 2026 22:48:18 +0000
Message-ID: <595831.patch.50aacc988230@nixpkgs.nixlore.dev>
In-Reply-To: <595831@nixpkgs.nixlore.dev>
References: <595831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595831/commits/50aacc988230fd1f25338ee14fec8e5967d3a713
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinxemoji/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinxemoji/default.nix b/pkgs/development/python-modules/sphinxemoji/default.nix
index 89804687e5dc..ed13992a3f6e 100644
--- a/pkgs/development/python-modules/sphinxemoji/default.nix
+++ b/pkgs/development/python-modules/sphinxemoji/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage rec {
     "doc"
   ];
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "sphinx-contrib";
     repo = "emojicodes";
