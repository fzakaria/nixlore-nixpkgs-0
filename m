From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmqtt: 1.0.5 -> 1.0.8
Date: Fri, 17 Jul 2026 13:19:59 +0000
Message-ID: <542943.patch.7d95fd37fd99@nixpkgs.nixlore.dev>
In-Reply-To: <542943@nixpkgs.nixlore.dev>
References: <542943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542943/commits/7d95fd37fd996f7e9c2b120948f0f88cf157951c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmqtt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qm/qmqtt/package.nix b/pkgs/by-name/qm/qmqtt/package.nix
index 76d688098766..dfddf68cea7f 100644
--- a/pkgs/by-name/qm/qmqtt/package.nix
+++ b/pkgs/by-name/qm/qmqtt/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qmqtt";
-  version = "1.0.5";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "emqx";
     repo = "qmqtt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OhRvVOJt5GRwNNKsXLpneDyx8SIptP6KAlIAsWOOcjo=";
+    hash = "sha256-oOXjfkB3e5qeqjqLF4HXeD0K9A0a2UcfdnqZIg3Gn6E=";
   };
 
   outputs = [
