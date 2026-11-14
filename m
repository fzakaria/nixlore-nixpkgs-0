From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.python-jose: mark insecure
Date: Sat, 14 Nov 2026 11:34:43 +0000
Message-ID: <588094.patch.6a6cce4faab0@nixpkgs.nixlore.dev>
In-Reply-To: <588094@nixpkgs.nixlore.dev>
References: <588094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588094/commits/6a6cce4faab0bde2c3ee74a67b6090c359dd1e40
X-GitHub-Login: Klipar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9029e892d61fa101f412b8b860618486af76e32d)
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
