From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-experimental: 0.4.1 -> 0.4.2
Date: Sat, 06 Jun 2026 11:53:30 +0000
Message-ID: <528768.patch.1db3d25d6a9e@nixpkgs.nixlore.dev>
In-Reply-To: <528768@nixpkgs.nixlore.dev>
References: <528768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528768/commits/1db3d25d6a9eef5cec4f9394ac82eca8a7c69ee4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-experimental/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-experimental/default.nix b/pkgs/development/python-modules/langchain-experimental/default.nix
index da4d8d1a8729..88a865a391e3 100644
--- a/pkgs/development/python-modules/langchain-experimental/default.nix
+++ b/pkgs/development/python-modules/langchain-experimental/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-experimental";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-experimental";
     tag = "libs/experimental/v${version}";
-    hash = "sha256-3hz63DCoym2V4b6Wzi0eH+B8mvGu7pqRNj3Ltk04UTk=";
+    hash = "sha256-4U3dqsjQFMq9mS97enutBzaJa53V7XTNnHEkzxEgpkw=";
   };
 
   sourceRoot = "${src.name}/libs/experimental";
