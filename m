From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pubnub: 10.6.3 -> 10.7.0
Date: Mon, 15 Jun 2026 06:50:22 +0000
Message-ID: <531904.patch.4eeb675665cb@nixpkgs.nixlore.dev>
In-Reply-To: <531904@nixpkgs.nixlore.dev>
References: <531904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531904/commits/4eeb675665cb6d74334d7750f6b1d4ac97ab4ac5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pubnub/python/compare/10.6.3...10.7.0

Changelog: https://github.com/pubnub/python/releases/tag/10.7.0
---
 pkgs/development/python-modules/pubnub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pubnub/default.nix b/pkgs/development/python-modules/pubnub/default.nix
index 21e5bb6928a8..64b8354bb5c3 100644
--- a/pkgs/development/python-modules/pubnub/default.nix
+++ b/pkgs/development/python-modules/pubnub/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pubnub";
-  version = "10.6.3";
+  version = "10.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pubnub";
     repo = "python";
     tag = finalAttrs.version;
-    hash = "sha256-gfbHYNP9qOq4FRr+YLwaAOg7XHhcDTanpotp9JMOpfA=";
+    hash = "sha256-gmih6CQdJa065U7lud7tZdRiGaH1SbD+/poTRDI4G+I=";
   };
 
   pythonRelaxDeps = [ "httpx" ];
