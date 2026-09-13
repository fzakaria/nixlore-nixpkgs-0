From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.notifications-python-client: 12.1.0 -> 12.2.0
Date: Sun, 13 Sep 2026 06:52:41 +0000
Message-ID: <562799.patch.0d6ec3af3445@nixpkgs.nixlore.dev>
In-Reply-To: <562799@nixpkgs.nixlore.dev>
References: <562799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562799/commits/0d6ec3af344572d8d0b55fe25a9b62ec809d8b75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alphagov/notifications-python-client/compare/12.1.0...12.2.0

Changelog: https://github.com/alphagov/notifications-python-client/blob/12.2.0/CHANGELOG.md
---
 .../python-modules/notifications-python-client/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/notifications-python-client/default.nix b/pkgs/development/python-modules/notifications-python-client/default.nix
index dbbd27abbc67..8c3b0bfe90aa 100644
--- a/pkgs/development/python-modules/notifications-python-client/default.nix
+++ b/pkgs/development/python-modules/notifications-python-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "notifications-python-client";
-  version = "12.1.0";
+  version = "12.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alphagov";
     repo = "notifications-python-client";
     tag = finalAttrs.version;
-    hash = "sha256-jaNALtQQBxBE2ofBw9ZXC4z5VCnclAAHYvPMTBK74tY=";
+    hash = "sha256-tUAubS20CSTYgzVPjE8r6jK2l9Qy3YKggW1YEEm1Rlg=";
   };
 
   postPatch = ''
