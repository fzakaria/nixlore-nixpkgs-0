From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.fifc: 0.1.1 -> 0.3.4
Date: Tue, 14 Jul 2026 21:55:06 +0000
Message-ID: <541967.patch.84e6d9fef24d@nixpkgs.nixlore.dev>
In-Reply-To: <541967@nixpkgs.nixlore.dev>
References: <541967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541967/commits/84e6d9fef24d0042c036e0c66636c90beed8aafa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fifc.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
index a3b4ae23068b..b216453d52d3 100644
--- a/pkgs/shells/fish/plugins/fifc.nix
+++ b/pkgs/shells/fish/plugins/fifc.nix
@@ -5,13 +5,13 @@
 }:
 buildFishPlugin rec {
   pname = "fifc";
-  version = "0.1.1";
+  version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "gazorby";
     repo = "fifc";
     rev = "v${version}";
-    hash = "sha256-p5E4Mx6j8hcM1bDbeftikyhfHxQ+qPDanuM1wNqGm6E=";
+    hash = "sha256-huBcOdjiRztGyqcMX4vnrr8lLjtWBcCYvBLXr1JNNQs=";
   };
 
   meta = {
