From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] home-assistant-custom-components.goodwe: 0.9.9.30 -> 0.9.9.31
Date: Sat, 04 Jul 2026 22:50:55 +0000
Message-ID: <538525.patch.c2c8ccee4332@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/c2c8ccee43325da1483b24c9848b6e25f8fecf79
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mletenay/home-assistant-goodwe-inverter/releases/tag/v0.9.9.31
---
 .../home-assistant/custom-components/goodwe/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/goodwe/package.nix b/pkgs/servers/home-assistant/custom-components/goodwe/package.nix
index 7c969d1423dc..90117352a044 100644
--- a/pkgs/servers/home-assistant/custom-components/goodwe/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/goodwe/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "mletenay";
   domain = "goodwe";
-  version = "0.9.9.30";
+  version = "0.9.9.31";
 
   src = fetchFromGitHub {
     owner = "mletenay";
     repo = "home-assistant-goodwe-inverter";
     tag = "v${version}";
-    hash = "sha256-/R0HBR1369gjjdCInbFzUaBEclw4PJDmgRGHtlUNvCA=";
+    hash = "sha256-aq3m1+XBE0f/+r3RiSXU1XFq+vUwKs0phis2B34c/8w=";
   };
 
   dependencies = [
