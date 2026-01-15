From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] sshx: Remove kranzes from maintainers
Date: Thu, 15 Jan 2026 09:09:37 +0000
Message-ID: <480301.patch.07301d613af5@nixpkgs.nixlore.dev>
In-Reply-To: <480301@nixpkgs.nixlore.dev>
References: <480301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480301/commits/07301d613af55371fc9e892f105a85f5c145804c
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sshx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/sshx/default.nix b/pkgs/tools/misc/sshx/default.nix
index 1aeb743ba6af..d4f9d81751df 100644
--- a/pkgs/tools/misc/sshx/default.nix
+++ b/pkgs/tools/misc/sshx/default.nix
@@ -43,7 +43,6 @@ let
           license = lib.licenses.mit;
           maintainers = with lib.maintainers; [
             pinpox
-            kranzes
           ];
           mainProgram = pname;
         };
