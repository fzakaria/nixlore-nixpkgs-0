From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] python3Packages.langchain-fireworks: mark as broken until 1.0 API releases are out
Date: Wed, 15 Oct 2025 18:28:50 +0000
Message-ID: <452333.patch.ce3eede048a6@nixpkgs.nixlore.dev>
In-Reply-To: <452333@nixpkgs.nixlore.dev>
References: <452333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452333/commits/ce3eede048a61256ad7ff00243e41fc64a69fb0b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-fireworks/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 730476cf819d..54dcb96c9874 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -79,5 +79,7 @@ buildPythonPackage rec {
     maintainers = [
       lib.maintainers.sarahec
     ];
+    # TODO Remove after the rest of langchain reaches 1.0
+    broken = true;
   };
 }
