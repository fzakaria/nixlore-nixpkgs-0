From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyload-ng: add knownVulnerabilities
Date: Sat, 11 Apr 2026 15:43:40 +0000
Message-ID: <509009.patch.eb7965220365@nixpkgs.nixlore.dev>
In-Reply-To: <509009@nixpkgs.nixlore.dev>
References: <509009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509009/commits/eb7965220365454219596609dd08d2eb14a62b6e
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyload-ng/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/py/pyload-ng/package.nix b/pkgs/by-name/py/pyload-ng/package.nix
index 0073097d9a28..973bbb79163e 100644
--- a/pkgs/by-name/py/pyload-ng/package.nix
+++ b/pkgs/by-name/py/pyload-ng/package.nix
@@ -68,5 +68,15 @@ python3.pkgs.buildPythonApplication rec {
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ ruby0b ];
     mainProgram = "pyload";
+    knownVulnerabilities = [
+      "CVE-2026-29778"
+      "CVE-2026-33314"
+      "CVE-2026-33509"
+      "CVE-2026-35463"
+      "CVE-2026-35464"
+      "CVE-2026-35586"
+      "CVE-2026-35592"
+      "CVE-2026-40071"
+    ];
   };
 }
