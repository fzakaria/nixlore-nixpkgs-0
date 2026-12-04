From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: 2026.11.1 -> 2026.12.0
Date: Fri, 04 Dec 2026 08:28:23 +0000
Message-ID: <597413.patch.221a8f13248a@nixpkgs.nixlore.dev>
In-Reply-To: <597413@nixpkgs.nixlore.dev>
References: <597413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597413/commits/221a8f13248a30992be68d6ca9680975ed3a0ce7
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloudflare/cloudflared/compare/2026.11.1...2026.12.0

Changelog: https://raw.githubusercontent.com/cloudflare/cloudflared/refs/tags/2026.12.0/RELEASE_NOTES
---
 pkgs/by-name/cl/cloudflared/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
index 42fba47b03ab..c8d6de29ab31 100644
--- a/pkgs/by-name/cl/cloudflared/package.nix
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cloudflared";
-  version = "2026.11.1";
+  version = "2026.12.0";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cloudflared";
     tag = finalAttrs.version;
-    hash = "sha256-8QtcFT7H+pNrphkp0dM6RnVahLiOlvLv5A8C4jowdJQ=";
+    hash = "sha256-06z8iVUYyfOAkdmeqoQ2ZAmG48mk9meQ6HcSM0BXtwQ=";
   };
 
-  vendorHash = "sha256-F6uCv7vxiRx7AZRqK37b4QG++JnEMez6yhM1qjipxdQ=";
+  vendorHash = "sha256-8iIdMCwcVZBdSEZOJDkFTZ5kDNS5ikzxinRZyIqRCkE=";
 
   ldflags = [
     "-s"
