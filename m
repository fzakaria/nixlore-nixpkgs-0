From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pretalx.plugins.llm: 0.5.0 -> 0.5.1
Date: Sun, 30 Nov 2025 21:36:18 +0000
Message-ID: <466668.patch.5affe7f23d7b@nixpkgs.nixlore.dev>
In-Reply-To: <466668@nixpkgs.nixlore.dev>
References: <466668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466668/commits/5affe7f23d7bbadce17ad9b82d009b73abe1b8a2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/why2025-datenzone/pretalx-llm/blob/v0.5.1/CHANGELOG.md
(cherry picked from commit 886ebc96f9e1ffc090e85fd5b097897dd543e525)
---
 pkgs/by-name/pr/pretalx/plugins/llm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/llm.nix b/pkgs/by-name/pr/pretalx/plugins/llm.nix
index bb043355a8e9..6720d177821f 100644
--- a/pkgs/by-name/pr/pretalx/plugins/llm.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/llm.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pretalx-llm";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "why2025-datenzone";
     repo = "pretalx-llm";
     rev = "v${version}";
-    hash = "sha256-Ga6Itvc+yL+p6K7w6WYTeNfxahaohDidDWnt0GtcWEM=";
+    hash = "sha256-KnL4X24RESAgO0Oh1k9c+K4zaho6CEFHMQvDeRdLBzs=";
   };
 
   build-system = [
