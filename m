From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-coding-agent: Update homepage
Date: Wed, 06 May 2026 08:00:10 +0000
Message-ID: <517210.patch.bfc748239c11@nixpkgs.nixlore.dev>
In-Reply-To: <517210@nixpkgs.nixlore.dev>
References: <517210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517210/commits/bfc748239c11d76f25cd099ae583e0cc35adff34
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the new homepage for the pi coding agent.
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index e61574f72bc7..7a1374f3f89a 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -81,7 +81,7 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "Coding agent CLI with read, bash, edit, write tools and session management";
-    homepage = "https://shittycodingagent.ai/";
+    homepage = "https://pi.dev/";
     downloadPage = "https://www.npmjs.com/package/@mariozechner/pi-coding-agent";
     changelog = "https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/CHANGELOG.md";
     license = lib.licenses.mit;
