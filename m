From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-rosetta: 0.10.3 -> 0.10.4
Date: Sun, 15 Nov 2026 12:42:20 +0000
Message-ID: <588583.patch.211c1dd8683a@nixpkgs.nixlore.dev>
In-Reply-To: <588583@nixpkgs.nixlore.dev>
References: <588583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588583/commits/211c1dd8683aa1e639f7c2a3760480acc81bccc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-rosetta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-rosetta/default.nix b/pkgs/development/python-modules/django-rosetta/default.nix
index c2e4757f9c76..32d81f923987 100644
--- a/pkgs/development/python-modules/django-rosetta/default.nix
+++ b/pkgs/development/python-modules/django-rosetta/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "django-rosetta";
-  version = "0.10.3";
+  version = "0.10.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mbi";
     repo = "django-rosetta";
     tag = "v${version}";
-    hash = "sha256-VnKbtzLY2+3RTk4gNZASuVSDGzfgoyr06RUNB2r0eDw=";
+    hash = "sha256-kR3nwrNYOTbQmyemYU3GMYNBYuqPaJ3ZyxdNo8I8fOM=";
   };
 
   build-system = [ setuptools ];
