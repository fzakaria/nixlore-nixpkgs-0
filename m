From: "OttNorml" <2350859+ottnorml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] semgrep: remove unused callPackage binding
Date: Tue, 02 Jun 2026 21:25:39 +0000
Message-ID: <527300.patch.cdb6a2ee8315@nixpkgs.nixlore.dev>
In-Reply-To: <527300@nixpkgs.nixlore.dev>
References: <527300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527300/commits/cdb6a2ee8315e8d6d7e989d30419d0cd8962fef3
X-GitHub-Login: ottnorml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semgrep/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index 0b4f5d0c8382..3b799e87c004 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  callPackage,
   fetchFromGitHub,
   semgrep-core,
 
