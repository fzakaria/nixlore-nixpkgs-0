From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiodiscover: enable darwin support
Date: Sat, 24 Oct 2026 19:38:50 +0000
Message-ID: <578463.patch.00ba73be9042@nixpkgs.nixlore.dev>
In-Reply-To: <578463@nixpkgs.nixlore.dev>
References: <578463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578463/commits/00ba73be9042e37cff03f75d9b10488a82c44beb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiodiscover/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiodiscover/default.nix b/pkgs/development/python-modules/aiodiscover/default.nix
index 0988e897fc17..661190f84bfa 100644
--- a/pkgs/development/python-modules/aiodiscover/default.nix
+++ b/pkgs/development/python-modules/aiodiscover/default.nix
@@ -52,6 +52,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "aiodiscover" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Python module to discover hosts via ARP and PTR lookup";
     homepage = "https://github.com/bdraco/aiodiscover";
