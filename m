From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] home-assistant-custom-components.bodymiscale: 2026.10.5 -> 2026.11.0
Date: Fri, 06 Nov 2026 01:25:09 +0000
Message-ID: <583840.patch.c04126fc4a72@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/c04126fc4a72c07149eb0b4625070cbbfeb1b68a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dckiller51/bodymiscale/compare/2026.10.5...2026.11.0
---
 .../home-assistant/custom-components/bodymiscale/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
index 7f7594249533..94fa03f774d5 100644
--- a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "dckiller51";
   domain = "bodymiscale";
-  version = "2026.10.5";
+  version = "2026.11.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     rev = version;
-    hash = "sha256-4JfglF1kVGBouKIhPodDU+V2cxZv5NX3mti9EvSOtIU=";
+    hash = "sha256-XuDPSvFjy5CcDcNzx8uXGGh1cbSiZnf3ky++6YDzmYE=";
   };
 
   dependencies = [
