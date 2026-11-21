From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charge-lnd: 0.3.1 -> 0.3.2
Date: Sat, 21 Nov 2026 13:46:56 +0000
Message-ID: <591318.patch.287b7e41f2fb@nixpkgs.nixlore.dev>
In-Reply-To: <591318@nixpkgs.nixlore.dev>
References: <591318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591318/commits/287b7e41f2fb9440cdbbe0f1baf7ccfce29ac8f3
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d1c1ce165b8579006229d2061fa25b202dbeb7a)
---
 pkgs/by-name/ch/charge-lnd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/charge-lnd/package.nix b/pkgs/by-name/ch/charge-lnd/package.nix
index e2e2c034c16c..dcc9eab1fe94 100644
--- a/pkgs/by-name/ch/charge-lnd/package.nix
+++ b/pkgs/by-name/ch/charge-lnd/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "charge-lnd";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "accumulator";
     repo = "charge-lnd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rACpIHVVq4q3iOEJgJbslCzEcP3qYrc3rZQ85YJfzoQ=";
+    hash = "sha256-tnCdTautTQMzMrCvcbLC8AJApb3MQ/ImacK6u6BGr8s=";
   };
 
   build-system = with python3Packages; [
