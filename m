From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-jose: mark insecure
Date: Fri, 06 Nov 2026 17:42:19 +0000
Message-ID: <584106.patch.9029e892d61f@nixpkgs.nixlore.dev>
In-Reply-To: <584106@nixpkgs.nixlore.dev>
References: <584106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584106/commits/9029e892d61fa101f412b8b860618486af76e32d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-jose/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/python-jose/default.nix b/pkgs/development/python-modules/python-jose/default.nix
index 0aafd036dc5a..4021a55a4f11 100644
--- a/pkgs/development/python-modules/python-jose/default.nix
+++ b/pkgs/development/python-modules/python-jose/default.nix
@@ -62,6 +62,9 @@ buildPythonPackage rec {
     description = "JOSE implementation in Python";
     homepage = "https://github.com/mpdavis/python-jose";
     changelog = "https://github.com/mpdavis/python-jose/releases/tag/${src.tag}";
+    knownVulnerabilities = [
+      "CVE-2026-120459"
+    ];
     license = lib.licenses.mit;
     maintainers = [ ];
   };
