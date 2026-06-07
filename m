From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.geopy: enable structuredAttrs
Date: Sun, 07 Jun 2026 12:22:47 +0000
Message-ID: <529119.patch.4cea6c4fcd88@nixpkgs.nixlore.dev>
In-Reply-To: <529119@nixpkgs.nixlore.dev>
References: <529119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529119/commits/4cea6c4fcd88888e51ede60087139da9e5891c77
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geopy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
index 632b8f6109be..44475e0ddbfc 100644
--- a/pkgs/development/python-modules/geopy/default.nix
+++ b/pkgs/development/python-modules/geopy/default.nix
@@ -14,6 +14,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.4.1";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "geopy";
     repo = "geopy";
