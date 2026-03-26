From: "April John" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] putty: add aprl as maintainer
Date: Thu, 26 Mar 2026 03:03:33 +0000
Message-ID: <503577.patch.72b07307037f@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/72b07307037fb1cea90e20c74d8791d28fb1ed6f
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
