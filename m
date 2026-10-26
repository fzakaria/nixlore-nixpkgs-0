From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.disposable-email-domains: 0.0.280 -> 0.0.286
Date: Mon, 26 Oct 2026 09:18:22 +0000
Message-ID: <579151.patch.1abf3a0659be@nixpkgs.nixlore.dev>
In-Reply-To: <579151@nixpkgs.nixlore.dev>
References: <579151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579151/commits/1abf3a0659be8758841757d33155c6dd0bd645e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/disposable-email-domains/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/disposable-email-domains/default.nix b/pkgs/development/python-modules/disposable-email-domains/default.nix
index 4b52f1a2fd21..43deb54b8ce7 100644
--- a/pkgs/development/python-modules/disposable-email-domains/default.nix
+++ b/pkgs/development/python-modules/disposable-email-domains/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "disposable-email-domains";
-  version = "0.0.280";
+  version = "0.0.286";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "disposable_email_domains";
     inherit (finalAttrs) version;
-    hash = "sha256-95i9iaARIVTWIMPggOWvPuyJpjEhqTPwfrEgHuFZylM=";
+    hash = "sha256-Ob7mYhZH+VAhUT+SL6ZZR63qCJ6Iits578m8n/ZLQfs=";
   };
 
   build-system = [
