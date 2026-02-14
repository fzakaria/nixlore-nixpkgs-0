From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mistral-vibe: relax agent-client-protocol
Date: Sat, 14 Feb 2026 16:47:06 +0000
Message-ID: <490438.patch.3d66745922f9@nixpkgs.nixlore.dev>
In-Reply-To: <490438@nixpkgs.nixlore.dev>
References: <490438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490438/commits/3d66745922f9fc3d06e8afa8ce0c4d7419970060
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-vibe/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index c258d84f9af6..5883d3eba806 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -29,6 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "agent-client-protocol"
     "gitpython"
     "mistralai"
     "pydantic"
