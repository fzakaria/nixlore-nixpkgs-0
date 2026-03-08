From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bimmer-connected: 0.17.3 -> 0.17.4
Date: Sun, 08 Mar 2026 14:33:39 +0000
Message-ID: <497919.patch.6b11a4b85ab3@nixpkgs.nixlore.dev>
In-Reply-To: <497919@nixpkgs.nixlore.dev>
References: <497919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497919/commits/6b11a4b85ab3e8436c98e790a99fefcb6ed1a737
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bimmer-connected/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bimmer-connected/default.nix b/pkgs/development/python-modules/bimmer-connected/default.nix
index bb1e96e45099..f734e52af2ac 100644
--- a/pkgs/development/python-modules/bimmer-connected/default.nix
+++ b/pkgs/development/python-modules/bimmer-connected/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "bimmer-connected";
-  version = "0.17.3";
+  version = "0.17.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bimmerconnected";
     repo = "bimmer_connected";
     tag = version;
-    hash = "sha256-XKKMOKvZO6CrAioflyhTWZrNJv1+5yqYPFL4Al8YPY8=";
+    hash = "sha256-wNrUZepfkEFPvU3HWop9JAjCHlK3v+xTuAUIZ0P4YtA=";
   };
 
   build-system = [
