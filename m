From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-scanner: enable __structuredAttrs
Date: Sun, 26 Jul 2026 19:14:44 +0000
Message-ID: <546038.patch.e9a4a3c628de@nixpkgs.nixlore.dev>
In-Reply-To: <546038@nixpkgs.nixlore.dev>
References: <546038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546038/commits/e9a4a3c628deb1aba703cd93c4856182787f1370
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/swh-scanner/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/swh-scanner/default.nix b/pkgs/development/python-modules/swh-scanner/default.nix
index 9423d307eb10..f5e8ddbdc2fe 100644
--- a/pkgs/development/python-modules/swh-scanner/default.nix
+++ b/pkgs/development/python-modules/swh-scanner/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.8.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.softwareheritage.org";
     group = "swh";
