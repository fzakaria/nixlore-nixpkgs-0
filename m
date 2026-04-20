From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.django-health-check: add dav-wolff to maintainers
Date: Mon, 20 Apr 2026 22:52:56 +0000
Message-ID: <511899.patch.76a052bd8c1b@nixpkgs.nixlore.dev>
In-Reply-To: <511899@nixpkgs.nixlore.dev>
References: <511899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511899/commits/76a052bd8c1bbfc87a80e049bfb3907a5d49e58d
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-health-check/default.nix           | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
index 655e2724a67b..48deb090ecd4 100644
--- a/pkgs/development/python-modules/django-health-check/default.nix
+++ b/pkgs/development/python-modules/django-health-check/default.nix
@@ -95,6 +95,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/codingjoe/django-health-check";
     changelog = "https://github.com/codingjoe/django-health-check/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ onny ];
+    maintainers = with lib.maintainers; [
+      onny
+      dav-wolff
+    ];
   };
 }
