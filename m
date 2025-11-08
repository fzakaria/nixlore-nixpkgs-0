From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc: add missing licenses
Date: Sat, 08 Nov 2025 19:55:47 +0000
Message-ID: <459856.patch.a1dc80ac3bbb@nixpkgs.nixlore.dev>
In-Reply-To: <459856@nixpkgs.nixlore.dev>
References: <459856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459856/commits/a1dc80ac3bbb7c543d2f7ebffd55c6eec715f779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/znc/modules.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
index 627b1f96ae5e..f89382bcc288 100644
--- a/pkgs/applications/networking/znc/modules.nix
+++ b/pkgs/applications/networking/znc/modules.nix
@@ -138,6 +138,8 @@ in
       description = "ZNC FiSH module";
       homepage = "https://github.com/oilslump/znc-fish";
       maintainers = [ ];
+      # has no license
+      license = lib.licenses.unfree;
     };
   };
 
@@ -215,6 +217,8 @@ in
     meta = {
       description = "ZNC privmsg module";
       homepage = "https://github.com/kylef/znc-contrib";
+      # has no license
+      license = lib.licenses.unfree;
     };
   };
 
