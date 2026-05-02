From: "Auguste Baum" <mail+github@augustebaum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.django-mdeditor: mark as vulnerable
Date: Sat, 02 May 2026 11:03:31 +0000
Message-ID: <515831.patch.3bd93d9c0e7d@nixpkgs.nixlore.dev>
In-Reply-To: <515831@nixpkgs.nixlore.dev>
References: <515831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515831/commits/3bd93d9c0e7dbfbad08fb69250013904c32cfcb7
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-mdeditor/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/django-mdeditor/default.nix b/pkgs/development/python-modules/django-mdeditor/default.nix
index 205c71de4f14..d80f497386bd 100644
--- a/pkgs/development/python-modules/django-mdeditor/default.nix
+++ b/pkgs/development/python-modules/django-mdeditor/default.nix
@@ -35,5 +35,9 @@ buildPythonPackage {
     changelog = "https://github.com/pylixm/django-mdeditor/releases";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ augustebaum ];
+    knownVulnerabilities = [
+      # https://nvd.nist.gov/vuln/detail/CVE-2025-13030
+      "CVE-2025-13030"
+    ];
   };
 }
