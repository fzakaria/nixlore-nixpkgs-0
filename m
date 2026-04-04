From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gitlike-commands: 0.3.0 -> 0.3.1
Date: Sat, 04 Apr 2026 11:17:03 +0000
Message-ID: <506576.patch.2b206b69b83b@nixpkgs.nixlore.dev>
In-Reply-To: <506576@nixpkgs.nixlore.dev>
References: <506576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506576/commits/2b206b69b83b0ca3d1129912e0c8dbd2299647bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gitlike-commands/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gitlike-commands/default.nix b/pkgs/development/python-modules/gitlike-commands/default.nix
index e1fb2f8d298d..cdb77ac46541 100644
--- a/pkgs/development/python-modules/gitlike-commands/default.nix
+++ b/pkgs/development/python-modules/gitlike-commands/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "gitlike-commands";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unixorn";
     repo = "gitlike-commands";
     tag = "v${version}";
-    hash = "sha256-Z0l8nCKov1iMJvI3YTHvg0ey+oPju3rgaKtmk6OX44g=";
+    hash = "sha256-7z6JJgTbELWor8GodtWRg51/oeakLcb9rAdT6K0/JQs=";
   };
 
   nativeBuildInputs = [ poetry-core ];
