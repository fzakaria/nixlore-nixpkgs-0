From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeno: 2.0.28 -> 2.0.29
Date: Sat, 05 Dec 2026 09:38:51 +0000
Message-ID: <597865.patch.9e308d7a0c98@nixpkgs.nixlore.dev>
In-Reply-To: <597865@nixpkgs.nixlore.dev>
References: <597865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597865/commits/9e308d7a0c98b827961c43e7ceb8b9c740ec71be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeno/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zeno/package.nix b/pkgs/by-name/ze/zeno/package.nix
index 079e57c0e96d..138c66d4f85e 100644
--- a/pkgs/by-name/ze/zeno/package.nix
+++ b/pkgs/by-name/ze/zeno/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "zeno";
-  version = "2.0.28";
+  version = "2.0.29";
 
   src = fetchFromGitHub {
     owner = "internetarchive";
     repo = "Zeno";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/9s6ZkQdLLNVeKteVR0D5FnEXZNv9uepOPA8CJ0aVQg=";
+    hash = "sha256-7GReMqZXrYuLBl73WF88tAIUSqUgXvukHJlhuMhiU1A=";
   };
 
-  vendorHash = "sha256-p4E1ZLj1AwBFS0ZlHaPdomuMXWxVV+IT+rRuYWnY1+A=";
+  vendorHash = "sha256-Rg2T1li/aGKL5Ai7+v/b5hrnYgP0wRp7f8yCjUrJdzM=";
 
   env.CGO_ENABLED = true;
   ldFlags = [
