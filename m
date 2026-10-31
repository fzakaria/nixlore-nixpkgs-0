From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bump-my-version: 1.6.7 -> 1.7.0
Date: Sat, 31 Oct 2026 23:56:16 +0000
Message-ID: <581593.patch.b6d1e22d99b3@nixpkgs.nixlore.dev>
In-Reply-To: <581593@nixpkgs.nixlore.dev>
References: <581593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581593/commits/b6d1e22d99b33699388fcaf5fb7c94adff78b55c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bump-my-version/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
index 41ef110098c3..562be759c688 100644
--- a/pkgs/development/python-modules/bump-my-version/default.nix
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "bump-my-version";
-  version = "1.6.7";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "callowayproject";
     repo = "bump-my-version";
     tag = version;
-    hash = "sha256-yg4LrqyTos7xJFu29m9E3BGx21kMFsviZD9L2uQWxXI=";
+    hash = "sha256-Dh0bSxZJPKPkxLSlFOs0+aYlCEEVGV/q3DkAbDnpNww=";
   };
 
   build-system = [
