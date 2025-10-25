From: "adeci" <alex.decious@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove args and ellipsis since no immediate application
Date: Sat, 25 Oct 2025 20:38:26 +0000
Message-ID: <455637.patch.03237c66520a@nixpkgs.nixlore.dev>
In-Reply-To: <455637@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637/commits/03237c66520af4bd17b95acc01f5fb6114a692e7
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 806ba325903f..50cbe03a7aab 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -70,9 +70,7 @@ lib.makeOverridable (
       gitConfigFile ? config.gitConfigFile,
       # Passthrough attributes
       passthru ? { },
-      # Allow other attributes to pass through
-      ...
-    }@args:
+    }:
 
     /*
       NOTE:
