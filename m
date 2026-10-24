From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.phx-class-registry: fix build
Date: Sat, 24 Oct 2026 21:38:32 +0000
Message-ID: <578517.patch.4af6ddea90fd@nixpkgs.nixlore.dev>
In-Reply-To: <578517@nixpkgs.nixlore.dev>
References: <578517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578517/commits/4af6ddea90fd479bd33ca6a886d26ec767de5b51
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pname was "class-registry", but the distribution is published as
"phx-class-registry", so pythonMetadataCheckPhase could not find its
metadata.

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/phx-class-registry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index 889e38139d2e..ae61e8764eca 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -7,7 +7,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "class-registry";
+  pname = "phx-class-registry";
   version = "5.1.1";
   pyproject = true;
 
