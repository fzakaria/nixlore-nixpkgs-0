From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/41] python3Packages.langchain-sail: relax pin on langchain-core
Date: Wed, 18 Nov 2026 23:30:24 +0000
Message-ID: <590152.patch.b3af0fe8c677@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/b3af0fe8c677439f6fd1c4340d4966a821aa2341
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-sail/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-sail/default.nix b/pkgs/development/python-modules/langchain-sail/default.nix
index 2edda6574746..0a438e6f1fe5 100644
--- a/pkgs/development/python-modules/langchain-sail/default.nix
+++ b/pkgs/development/python-modules/langchain-sail/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  pythonRelaxDeps = [ "langchain-core" ];
+
   dependencies = [
     langchain-core
     langchain-community
