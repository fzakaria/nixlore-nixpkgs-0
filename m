From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: add esch
Date: Mon, 13 Jul 2026 15:08:04 +0000
Message-ID: <541491.patch.4af5e036ff80@nixpkgs.nixlore.dev>
In-Reply-To: <541491@nixpkgs.nixlore.dev>
References: <541491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541491/commits/4af5e036ff8053c0f656f9524e2bacab0fd61b1a
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lubelogger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 59cb8f6d46e0..61a5fa4cddbc 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -40,7 +40,7 @@ buildDotnetModule rec {
     changelog = "https://github.com/hargata/lubelog/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      eschguy
+      esch
       lyndeno
     ];
     mainProgram = "CarCareTracker";
