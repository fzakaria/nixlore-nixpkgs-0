From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-wrapper: set pname and version
Date: Fri, 15 May 2026 10:33:56 +0000
Message-ID: <520388.patch.ddcc30fdfe51@nixpkgs.nixlore.dev>
In-Reply-To: <520388@nixpkgs.nixlore.dev>
References: <520388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520388/commits/ddcc30fdfe5142fd1594c87f68222b9a32866422
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
index 8e19952f9e42..09337349dac7 100644
--- a/pkgs/by-name/re/retroarch-bare/wrapper.nix
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -31,7 +31,8 @@ let
   );
 in
 symlinkJoin {
-  name = "retroarch-with-cores-${lib.getVersion retroarch-bare}";
+  pname = "retroarch-with-cores";
+  version = lib.getVersion retroarch-bare;
 
   paths = [ retroarch-bare ] ++ cores;
 
