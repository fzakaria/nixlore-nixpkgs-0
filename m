From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jfx-bridge: enable __darwinAllowLocalNetworking
Date: Mon, 18 May 2026 14:19:30 +0000
Message-ID: <521602.patch.8dfb41597ec1@nixpkgs.nixlore.dev>
In-Reply-To: <521602@nixpkgs.nixlore.dev>
References: <521602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521602/commits/8dfb41597ec194fa10630a4b0cbce042fdefe367
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jfx-bridge/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jfx-bridge/default.nix b/pkgs/development/python-modules/jfx-bridge/default.nix
index 9e584acaee87..732529274016 100644
--- a/pkgs/development/python-modules/jfx-bridge/default.nix
+++ b/pkgs/development/python-modules/jfx-bridge/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     "test_remote_inheritance"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "jfx_bridge" ];
 
   meta = {
