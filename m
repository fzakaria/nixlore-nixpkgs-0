From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.notifications-python-client: 12.2.0 -> 13.0.0
Date: Fri, 23 Oct 2026 20:26:06 +0000
Message-ID: <578034.patch.86daa0c43378@nixpkgs.nixlore.dev>
In-Reply-To: <578034@nixpkgs.nixlore.dev>
References: <578034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578034/commits/86daa0c43378596074871b53dc5e7f346f296252
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alphagov/notifications-python-client/compare/12.2.0...13.0.0

Changelog: https://github.com/alphagov/notifications-python-client/blob/13.0.0/CHANGELOG.md
---
 .../python-modules/notifications-python-client/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/notifications-python-client/default.nix b/pkgs/development/python-modules/notifications-python-client/default.nix
index 8c3b0bfe90aa..1f06c0e73ec7 100644
--- a/pkgs/development/python-modules/notifications-python-client/default.nix
+++ b/pkgs/development/python-modules/notifications-python-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "notifications-python-client";
-  version = "12.2.0";
+  version = "13.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alphagov";
     repo = "notifications-python-client";
     tag = finalAttrs.version;
-    hash = "sha256-tUAubS20CSTYgzVPjE8r6jK2l9Qy3YKggW1YEEm1Rlg=";
+    hash = "sha256-LsYMiiZ5KQfxxxO7bcQPKrP7sDebGnkjy5MgjfpmNxs=";
   };
 
   postPatch = ''
