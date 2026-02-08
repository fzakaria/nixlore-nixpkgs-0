From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.auth_oidc: 0.6.3-alpha -> 0.6.5-alpha
Date: Sun, 08 Feb 2026 02:42:37 +0000
Message-ID: <488186.patch.3636d93f8989@nixpkgs.nixlore.dev>
In-Reply-To: <488186@nixpkgs.nixlore.dev>
References: <488186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488186/commits/3636d93f8989f84fcde181139c585aef631b8470
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/auth_oidc/package.nix  | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
index afe3f08d8307..bfb8233a4892 100644
--- a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
@@ -5,25 +5,27 @@
   aiofiles,
   bcrypt,
   jinja2,
+  joserfc,
   python-jose,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "christaangoossens";
   domain = "auth_oidc";
-  version = "0.6.3-alpha";
+  version = "0.6.5-alpha";
 
   src = fetchFromGitHub {
     owner = "christiaangoossens";
     repo = "hass-oidc-auth";
     tag = "v${version}";
-    hash = "sha256-+R2IIs9MixR8epVpk4QycN8PjOfRITlZ+oUbdPEk2eA=";
+    hash = "sha256-nclrSO6KmPnwXRPuuFwR6iYHsyfqcelPRGERWVJpdyk=";
   };
 
   dependencies = [
     aiofiles
     bcrypt
     jinja2
+    joserfc
     python-jose
   ];
 
