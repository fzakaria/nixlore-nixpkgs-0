From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3pystatus: 3.35-unstable-2026-09-14 -> 3.35-unstable-2026-10-02
Date: Mon, 05 Oct 2026 06:50:21 +0000
Message-ID: <570404.patch.eb6270d9c39c@nixpkgs.nixlore.dev>
In-Reply-To: <570404@nixpkgs.nixlore.dev>
References: <570404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570404/commits/eb6270d9c39cbddbeee8307d172a121fb76386f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3pystatus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
index 761c57eff321..536322b3a773 100644
--- a/pkgs/by-name/i3/i3pystatus/package.nix
+++ b/pkgs/by-name/i3/i3pystatus/package.nix
@@ -14,7 +14,7 @@
 python3Packages.buildPythonApplication rec {
   # i3pystatus moved to rolling release:
   # https://github.com/enkore/i3pystatus/issues/584
-  version = "3.35-unstable-2026-09-14";
+  version = "3.35-unstable-2026-10-02";
   pname = "i3pystatus";
   pyproject = true;
   build-system = [ python3Packages.setuptools ];
@@ -22,8 +22,8 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "enkore";
     repo = "i3pystatus";
-    rev = "6eba55f345e1674bfbef28dfdb0a6ff76ade9f0c";
-    hash = "sha256-ZXJCsPoAYxxqhawqnXtTXkHMGcjOSkFnNcYGidfBvLw=";
+    rev = "2cdd90728f6a19b4d7c8346ca76a9fe818898a43";
+    hash = "sha256-7cqdstL+X/uPLV64zNRhLjHwzQglXwSpbpnbIOmOIjg=";
   };
 
   patches = [
