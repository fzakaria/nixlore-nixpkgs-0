From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plastexdepgraph: 0.0.4 -> 0.0.5
Date: Fri, 29 Aug 2025 23:36:01 +0000
Message-ID: <438432.patch.a86781facc17@nixpkgs.nixlore.dev>
In-Reply-To: <438432@nixpkgs.nixlore.dev>
References: <438432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438432/commits/a86781facc172c491fc7d16a6da7cb433cbf2aae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plastexdepgraph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plastexdepgraph/default.nix b/pkgs/development/python-modules/plastexdepgraph/default.nix
index 768184e77391..7b98cb0de1e2 100644
--- a/pkgs/development/python-modules/plastexdepgraph/default.nix
+++ b/pkgs/development/python-modules/plastexdepgraph/default.nix
@@ -12,7 +12,7 @@
 }:
 buildPythonPackage {
   pname = "plastexdepgraph";
-  version = "0.0.4";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
