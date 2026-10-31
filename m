From: "kosoyyagent" <kosoyy99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] voiceio: 1.15.1 -> 1.15.2
Date: Sat, 31 Oct 2026 00:32:23 +0000
Message-ID: <581201.patch.1c0ab437c76c@nixpkgs.nixlore.dev>
In-Reply-To: <581201@nixpkgs.nixlore.dev>
References: <581201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581201/commits/1c0ab437c76cfc67ba6c74f5994ee82111e127e5
X-GitHub-Login: kosoyyagent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
index b0975460e691..47371df65c22 100644
--- a/pkgs/by-name/vo/voiceio/package.nix
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -38,14 +38,14 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "voiceio";
-  version = "1.15.1";
+  version = "1.15.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Hugo0";
     repo = "voiceio";
     tag = "v${version}";
-    hash = "sha256-Bh5YMT9ZHRRMJZX2i+altxj20ETUZH/aILw67s/urY8=";
+    hash = "sha256-AoPRNlkUsIFq9heXVfFLl/gFTaDzc8nYSWgQl7BUi2o=";
   };
 
   build-system = with python3Packages; [
