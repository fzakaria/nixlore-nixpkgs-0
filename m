From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiorpcx: allow local networking on darwin
Date: Tue, 12 May 2026 07:05:03 +0000
Message-ID: <519282.patch.8486ce0d34a4@nixpkgs.nixlore.dev>
In-Reply-To: <519282@nixpkgs.nixlore.dev>
References: <519282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519282/commits/8486ce0d34a4f19752837ae08ae2debfdb76bfd6
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiorpcx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiorpcx/default.nix b/pkgs/development/python-modules/aiorpcx/default.nix
index db81da35fc38..50bb05f7ac11 100644
--- a/pkgs/development/python-modules/aiorpcx/default.nix
+++ b/pkgs/development/python-modules/aiorpcx/default.nix
@@ -52,6 +52,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aiorpcx" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Transport, protocol and framing-independent async RPC client and server implementation";
     homepage = "https://github.com/kyuupichan/aiorpcX";
