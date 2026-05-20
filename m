From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zbctl: 8.4.19 -> 8.5.25
Date: Wed, 20 May 2026 06:16:30 +0000
Message-ID: <522152.patch.b77b0e8e3f47@nixpkgs.nixlore.dev>
In-Reply-To: <522152@nixpkgs.nixlore.dev>
References: <522152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522152/commits/b77b0e8e3f47f2060beccef70eab26f7775c3eaa
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zb/zbctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zb/zbctl/package.nix b/pkgs/by-name/zb/zbctl/package.nix
index 4b6a5c6d3a6f..5dbca4548c6f 100644
--- a/pkgs/by-name/zb/zbctl/package.nix
+++ b/pkgs/by-name/zb/zbctl/package.nix
@@ -6,18 +6,18 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zbctl";
-  version = "8.4.19";
+  version = "8.5.25";
 
   src =
     if stdenvNoCC.hostPlatform.system == "x86_64-darwin" then
       fetchurl {
         url = "https://github.com/camunda/zeebe/releases/download/${finalAttrs.version}/zbctl.darwin";
-        hash = "sha256-RuZX9TWuXBxxegLw0La0l9/6zh96V/2trJvZUoCvTKk=";
+        hash = "sha256-MMal+M7cJSeysr5j3LVSc3CoByHUoq5h6XzJSKknCWE=";
       }
     else if stdenvNoCC.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://github.com/camunda/zeebe/releases/download/${finalAttrs.version}/zbctl";
-        hash = "sha256-NTJqmcOzpOzHjrtOHBU2J3u0f7sESBeZMbb8kx3zR38=";
+        hash = "sha256-EzPIKBgs0zkoLbGQPxKIeRbNCQvfiVthb3IKBZZItlQ=";
       }
     else
       throw "Unsupported platform ${stdenvNoCC.hostPlatform.system}";
