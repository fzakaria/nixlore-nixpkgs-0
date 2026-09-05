From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-chat-linux: 5.39.27-1 -> 5.39.28-1
Date: Sat, 05 Sep 2026 10:26:49 +0000
Message-ID: <560152.patch.b24a85fd8bce@nixpkgs.nixlore.dev>
In-Reply-To: <560152@nixpkgs.nixlore.dev>
References: <560152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560152/commits/b24a85fd8bceed6da4370dea293b04a03ec8f409
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-chat-linux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-chat-linux/package.nix b/pkgs/by-name/go/google-chat-linux/package.nix
index 4aeee8984a5f..d76716f865b2 100644
--- a/pkgs/by-name/go/google-chat-linux/package.nix
+++ b/pkgs/by-name/go/google-chat-linux/package.nix
@@ -10,16 +10,16 @@
 
 buildNpmPackage rec {
   pname = "google-chat-linux";
-  version = "5.39.27-1";
+  version = "5.39.28-1";
 
   src = fetchFromGitHub {
     owner = "squalou";
     repo = "google-chat-linux";
     tag = version;
-    hash = "sha256-4wSOjxCZqz+7Ep3JM0uF76EWgCPr7R2g5JyxWj798hM=";
+    hash = "sha256-NSWNqFNMmrgCKdTxAxqMl7oZS9YGAisvD2YpXCH4s0A=";
   };
 
-  npmDepsHash = "sha256-hpTTI9k9HlNwyFHXltskTmG2V72S7zwOOXJOmSO7nOQ=";
+  npmDepsHash = "sha256-Lgo3pGmaRMawH4m264W0CwpIuiVZZbqhI5OHXOKau9c=";
   dontNpmBuild = true;
 
   nativeBuildInputs = [
