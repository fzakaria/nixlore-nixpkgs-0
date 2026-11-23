From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allegro4: disable auto updates
Date: Mon, 23 Nov 2026 08:41:09 +0000
Message-ID: <592020.patch.ae0a87fa3c2b@nixpkgs.nixlore.dev>
In-Reply-To: <592020@nixpkgs.nixlore.dev>
References: <592020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592020/commits/ae0a87fa3c2b0b1ec8463f173a04b88a9ff47d8b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/al/allegro4/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/allegro4/package.nix b/pkgs/by-name/al/allegro4/package.nix
index 021299064f12..b8d545a0d5ba 100644
--- a/pkgs/by-name/al/allegro4/package.nix
+++ b/pkgs/by-name/al/allegro4/package.nix
@@ -25,6 +25,8 @@
 
 stdenv.mkDerivation rec {
   pname = "allegro";
+  # nixpkgs-update: no auto update
+  # 4.4.3.1 is the last 4.x release; newer releases in this repo are allegro5
   version = "4.4.3.1";
 
   src = fetchurl {
