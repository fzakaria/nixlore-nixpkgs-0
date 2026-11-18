From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/41] python3Packages.langchain-azure-dynamic-sessions: relax pin on langchain-core
Date: Wed, 18 Nov 2026 23:30:19 +0000
Message-ID: <590152.patch.51b8856a9ac7@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/51b8856a9ac758cf354f4d4cb5808907c3e4ee93
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin SWE-2 High
---
 .../python-modules/langchain-azure-dynamic-sessions/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix b/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
index fb917ce10db3..77a07af63eca 100644
--- a/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
+++ b/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage rec {
 
   build-system = [ uv-build ];
 
+  pythonRelaxDeps = [ "langchain-core" ];
+
   dependencies = [
     azure-core
     azure-identity
