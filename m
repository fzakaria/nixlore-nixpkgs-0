From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pretalx: relax redis constraint
Date: Sat, 17 Oct 2026 11:30:51 +0000
Message-ID: <575217.patch.01ed0a6c754a@nixpkgs.nixlore.dev>
In-Reply-To: <575217@nixpkgs.nixlore.dev>
References: <575217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575217/commits/01ed0a6c754a418776ff6012f4f896c27f229cdd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 4c5a53cb059f..a83cde70d7fb 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -91,6 +91,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "pillow"
     "publicsuffixlist"
     "python-dateutil"
+    "redis"
     "reportlab"
     "requests"
     "rules"
