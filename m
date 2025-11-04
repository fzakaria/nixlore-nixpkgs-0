From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tailer: add liberodark to maintainers
Date: Tue, 04 Nov 2025 17:04:36 +0000
Message-ID: <458526.patch.4c41bd8fcb8a@nixpkgs.nixlore.dev>
In-Reply-To: <458526@nixpkgs.nixlore.dev>
References: <458526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458526/commits/4c41bd8fcb8aebc71c460cae159a93505be2bed4
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailer/package.nix b/pkgs/by-name/ta/tailer/package.nix
index 7f2ddec8ede4..06567867ac9f 100644
--- a/pkgs/by-name/ta/tailer/package.nix
+++ b/pkgs/by-name/ta/tailer/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "CLI tool to insert lines when command output stops";
     homepage = "https://github.com/hionay/tailer";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ liberodark ];
     license = lib.licenses.mit;
     mainProgram = "tailer";
   };
