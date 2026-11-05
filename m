From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pi-coding-agent: remove unused param
Date: Thu, 05 Nov 2026 14:36:51 +0000
Message-ID: <583638.patch.d635c4d6afce@nixpkgs.nixlore.dev>
In-Reply-To: <583638@nixpkgs.nixlore.dev>
References: <583638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583638/commits/d635c4d6afced24632f7e6e9782561db982c0f75
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index e556dd861db8..9e20e5d555c6 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -9,7 +9,6 @@
   ripgrep,
   fd,
   makeBinaryWrapper,
-  stdenvNoCC,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "pi-coding-agent";
