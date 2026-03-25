From: "April John" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] putty: add aprl as maintainer
Date: Wed, 25 Mar 2026 17:19:10 +0000
Message-ID: <503441.patch.f609f155ae13@nixpkgs.nixlore.dev>
In-Reply-To: <503441@nixpkgs.nixlore.dev>
References: <503441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503441/commits/f609f155ae13ae4f68523325768947ed232ad77a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72b07307037fb1cea90e20c74d8791d28fb1ed6f)
---
 pkgs/applications/networking/remote/putty/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/remote/putty/default.nix b/pkgs/applications/networking/remote/putty/default.nix
index a402394e3b5b..30f963d66c0b 100644
--- a/pkgs/applications/networking/remote/putty/default.nix
+++ b/pkgs/applications/networking/remote/putty/default.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
+    maintainers = with lib.maintainers; [ aprl ];
     description = "Free Telnet/SSH Client";
     longDescription = ''
       PuTTY is a free implementation of Telnet and SSH for Windows and Unix
