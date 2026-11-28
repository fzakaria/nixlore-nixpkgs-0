From: "TheToddLuci0" <26094248+TheToddLuci0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.djangorestframework_3_17: mark insecure
Date: Sat, 28 Nov 2026 16:00:33 +0000
Message-ID: <594616.patch.9f82aa8781ed@nixpkgs.nixlore.dev>
In-Reply-To: <594616@nixpkgs.nixlore.dev>
References: <594616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594616/commits/9f82aa8781ed1f2872737cf83e6f14f25e14b025
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/djangorestframework/3_17.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/djangorestframework/3_17.nix b/pkgs/development/python-modules/djangorestframework/3_17.nix
index b13cf798cd5c..cdcb6be92afe 100644
--- a/pkgs/development/python-modules/djangorestframework/3_17.nix
+++ b/pkgs/development/python-modules/djangorestframework/3_17.nix
@@ -79,5 +79,10 @@ buildPythonPackage (finalAttrs: {
     description = "Web APIs for Django, made easy";
     homepage = "https://www.django-rest-framework.org/";
     license = lib.licenses.bsd2;
+    knownVulnerabilities = [
+      "CVE-2026-114138"
+      "CVE-2026-114136"
+      "CVE-2026-114137"
+    ];
   };
 })
