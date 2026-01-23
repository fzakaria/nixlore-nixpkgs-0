From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dom-toml: 2.2.0 -> 2.3.0
Date: Fri, 23 Jan 2026 12:13:35 +0000
Message-ID: <483051.patch.b93a291ff045@nixpkgs.nixlore.dev>
In-Reply-To: <483051@nixpkgs.nixlore.dev>
References: <483051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483051/commits/b93a291ff0456b9e5a34b2a85ce0d58f12d1d7cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dom-toml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dom-toml/default.nix b/pkgs/development/python-modules/dom-toml/default.nix
index 8b94a193f4bd..ab9406d6c45a 100644
--- a/pkgs/development/python-modules/dom-toml/default.nix
+++ b/pkgs/development/python-modules/dom-toml/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "dom-toml";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domdfcoding";
     repo = "dom_toml";
     tag = "v${version}";
-    hash = "sha256-2kO/6spc+y/ltHf493JkSKI0vGuJu2a29fqsW/EDFxE=";
+    hash = "sha256-ukRnQecbgZBdTHhyEBIoHUwGTwQVJxo+u7Dqg4Kjvsw=";
   };
 
   build-system = [ flit-core ];
