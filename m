From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ncps: 0.9.0 -> 0.9.1
Date: Sun, 22 Feb 2026 08:43:22 +0000
Message-ID: <492975.patch.1fbb5a1a6aa5@nixpkgs.nixlore.dev>
In-Reply-To: <492975@nixpkgs.nixlore.dev>
References: <492975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492975/commits/1fbb5a1a6aa5d08333f8509a06055f8a5920717f
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 902156b58c1e..08c70b879673 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -21,13 +21,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ncps";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "kalbasit";
     repo = "ncps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jZxh4y1bKHbSSGphN3TSR9TiQqfkNhdr8GQekldC1FM=";
+    hash = "sha256-cu7fgzQTpo8aLpK0/kJ3xcCVFCmFMQ6RKwUWW5Zwu6s=";
   };
 
   # XXX: ncps is built with Go 1.25.6 that is available in release-25.11 but
