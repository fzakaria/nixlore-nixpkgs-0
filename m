From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandera: 0.33.0 -> 0.33.1
Date: Wed, 02 Sep 2026 13:43:55 +0000
Message-ID: <559152.patch.02469fb2fbae@nixpkgs.nixlore.dev>
In-Reply-To: <559152@nixpkgs.nixlore.dev>
References: <559152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559152/commits/02469fb2fbae14b506067c3faa3ddb3e161e012c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
index 790904b129d5..e130e0b03d05 100644
--- a/pkgs/development/python-modules/pandera/default.nix
+++ b/pkgs/development/python-modules/pandera/default.nix
@@ -49,7 +49,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pandera";
-  version = "0.33.0";
+  version = "0.33.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -57,7 +57,7 @@ buildPythonPackage (finalAttrs: {
     owner = "unionai-oss";
     repo = "pandera";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QW+od2owqkErtz8fZc+LFVtsVAdMZFtUnR+9eaAXPK4=";
+    hash = "sha256-5sM/iEbv1+ojqwL/E9cVQxJW3u1dlzMQ6iAiKAjV+DI=";
   };
 
   build-system = [
