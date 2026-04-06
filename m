From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiocurrencylayer: 1.0.6 -> 1.1.0
Date: Mon, 06 Apr 2026 23:21:50 +0000
Message-ID: <507413.patch.35d15332e378@nixpkgs.nixlore.dev>
In-Reply-To: <507413@nixpkgs.nixlore.dev>
References: <507413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507413/commits/35d15332e378471dfe162b0f37c6e2cb5f505c92
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/aiocurrencylayer/compare/1.0.6...1.1.0

Changelog: https://github.com/home-assistant-ecosystem/aiocurrencylayer/releases/tag/1.1.0
---
 pkgs/development/python-modules/aiocurrencylayer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiocurrencylayer/default.nix b/pkgs/development/python-modules/aiocurrencylayer/default.nix
index 4ff82362cf5a..33e06824e567 100644
--- a/pkgs/development/python-modules/aiocurrencylayer/default.nix
+++ b/pkgs/development/python-modules/aiocurrencylayer/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "aiocurrencylayer";
-  version = "1.0.6";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "aiocurrencylayer";
     tag = version;
-    hash = "sha256-VOzgWN+dDPaGEcahFPSWjBR989b9eNkx4zcnI9o2Xiw=";
+    hash = "sha256-l9M9ejcaXLkIFtD3Qz3dkTR4xDIZuT94OT4yg/6ipYA=";
   };
 
   nativeBuildInputs = [ poetry-core ];
