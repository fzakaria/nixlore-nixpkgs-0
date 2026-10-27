From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.livisi: 1.0.3 -> 1.0.4
Date: Tue, 27 Oct 2026 13:56:52 +0000
Message-ID: <579663.patch.6ed565ab50b7@nixpkgs.nixlore.dev>
In-Reply-To: <579663@nixpkgs.nixlore.dev>
References: <579663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579663/commits/6ed565ab50b7577d36c4b424e534cdb24c47d395
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livisi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/livisi/default.nix b/pkgs/development/python-modules/livisi/default.nix
index 69746e597931..9d3274655e62 100644
--- a/pkgs/development/python-modules/livisi/default.nix
+++ b/pkgs/development/python-modules/livisi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "livisi";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "planbnet";
     repo = "livisi";
     tag = "v${version}";
-    hash = "sha256-EiPq2eyqClwO3kwQKw7ZsuLVrq6QG55IY4OIWSQW0WA=";
+    hash = "sha256-NJyLgm/VZH5wxdEnFz7F5qqrfh3JDX4q+9e+nu7DGp0=";
   };
 
   build-system = [ setuptools ];
