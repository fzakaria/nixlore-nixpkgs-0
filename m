From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3pystatus: 3.35-unstable-2026-10-02 -> 3.35-unstable-2026-10-07
Date: Fri, 16 Oct 2026 09:55:52 +0000
Message-ID: <574781.patch.a6493c107d5b@nixpkgs.nixlore.dev>
In-Reply-To: <574781@nixpkgs.nixlore.dev>
References: <574781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574781/commits/a6493c107d5bd511c2b3f5f1d27f179a69722db9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3pystatus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
index 536322b3a773..f12fcf4da181 100644
--- a/pkgs/by-name/i3/i3pystatus/package.nix
+++ b/pkgs/by-name/i3/i3pystatus/package.nix
@@ -14,7 +14,7 @@
 python3Packages.buildPythonApplication rec {
   # i3pystatus moved to rolling release:
   # https://github.com/enkore/i3pystatus/issues/584
-  version = "3.35-unstable-2026-10-02";
+  version = "3.35-unstable-2026-10-07";
   pname = "i3pystatus";
   pyproject = true;
   build-system = [ python3Packages.setuptools ];
@@ -22,8 +22,8 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "enkore";
     repo = "i3pystatus";
-    rev = "2cdd90728f6a19b4d7c8346ca76a9fe818898a43";
-    hash = "sha256-7cqdstL+X/uPLV64zNRhLjHwzQglXwSpbpnbIOmOIjg=";
+    rev = "701ec62379e6b95ec4bee3514bf9c4519303a0fa";
+    hash = "sha256-BtlHGKRzG0Po0Fj2DKGYuApNPFAH2iwYMJM43JP3Iho=";
   };
 
   patches = [
