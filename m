From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: passthrough licenses and changelogs
Date: Tue, 06 Oct 2026 17:14:45 +0000
Message-ID: <570941.patch.b5b9234b1541@nixpkgs.nixlore.dev>
In-Reply-To: <570941@nixpkgs.nixlore.dev>
References: <570941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570941/commits/b5b9234b1541fdd037899e26d1400bd83840ff4d
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
index 1b7c744d2f1f..c3983449ff9c 100644
--- a/pkgs/by-name/mp/mpv/package.nix
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -173,9 +173,11 @@ symlinkJoin {
   meta = {
     inherit (mpv-unwrapped.meta)
       homepage
+      changelog
       description
       longDescription
       maintainers
+      license
       ;
     mainProgram = "mpv";
   };
