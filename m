From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h3_4: 4.2.0 -> 4.3.0
Date: Sat, 23 Aug 2025 21:16:59 +0000
Message-ID: <436291.patch.2170297e6288@nixpkgs.nixlore.dev>
In-Reply-To: <436291@nixpkgs.nixlore.dev>
References: <436291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436291/commits/2170297e6288d299bbcc5050df7add17bff3be1f
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://raw.githubusercontent.com/uber/h3/v4.3.0/CHANGELOG.md
https://github.com/uber/h3/compare/refs/tags/v4.2.1...refs/tags/v4.3.0
---
 pkgs/development/misc/h3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/h3/default.nix b/pkgs/development/misc/h3/default.nix
index 8f73097b3085..83228cb58460 100644
--- a/pkgs/development/misc/h3/default.nix
+++ b/pkgs/development/misc/h3/default.nix
@@ -55,7 +55,7 @@ in
   };
 
   h3_4 = generic {
-    version = "4.2.0";
-    hash = "sha256-SzuxoYjsXCLhlAhQS7JoKvH8C3vquXttf58d4LnkeVM=";
+    version = "4.3.0";
+    hash = "sha256-DUILKZ1QvML6qg+WdOxir6zRsgTvk+En6yjeFf6MQBg=";
   };
 }
