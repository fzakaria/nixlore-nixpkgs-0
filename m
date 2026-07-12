From: "sinanmohd" <sinan@sinanmohd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dendrite: set mainProgram
Date: Sun, 12 Jul 2026 09:08:46 +0000
Message-ID: <540989.patch.1b97280b9bc7@nixpkgs.nixlore.dev>
In-Reply-To: <540989@nixpkgs.nixlore.dev>
References: <540989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540989/commits/1b97280b9bc7190dd11547b403b749ca2d7d7548
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dendrite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/dendrite/package.nix b/pkgs/by-name/de/dendrite/package.nix
index 227a78356917..6186e6723e06 100644
--- a/pkgs/by-name/de/dendrite/package.nix
+++ b/pkgs/by-name/de/dendrite/package.nix
@@ -67,6 +67,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     homepage = "https://element-hq.github.io/dendrite";
+    mainProgram = "dendrite";
     description = "Second-generation Matrix homeserver written in Go";
     changelog = "https://github.com/element-hq/dendrite/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
