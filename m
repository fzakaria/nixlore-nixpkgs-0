From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixt: 2.9.4 -> 2.9.5
Date: Sun, 06 Dec 2026 04:39:52 +0000
Message-ID: <598201.patch.c440642e9d94@nixpkgs.nixlore.dev>
In-Reply-To: <598201@nixpkgs.nixlore.dev>
References: <598201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598201/commits/c440642e9d9452453da3b148d2fd3dd8626d4b2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/nixd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 96264a2c41d5..41115ccb070e 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -25,13 +25,13 @@
 let
   nixComponents = nixVersions.latest.libs;
   common = rec {
-    version = "2.9.4";
+    version = "2.9.5";
 
     src = fetchFromGitHub {
       owner = "nix-community";
       repo = "nixd";
       tag = version;
-      hash = "sha256-iBoajmSfgWQ7dJGrL8I2qgK+TsS1lDTnGSTo/qwsfbc=";
+      hash = "sha256-7cq55AkDEtPomxevjrhgkjz0itKnwwcjeUAz0gI+yEY=";
     };
 
     nativeBuildInputs = [
