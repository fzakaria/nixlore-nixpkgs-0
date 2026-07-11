From: "Austin Eschweiler" <8880292+Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lubelogger: 1.6.8 -> 1.6.9
Date: Sat, 11 Jul 2026 00:23:18 +0000
Message-ID: <540553.patch.b8dd0ace678a@nixpkgs.nixlore.dev>
In-Reply-To: <540553@nixpkgs.nixlore.dev>
References: <540553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540553/commits/b8dd0ace678ab3e9fc833d01ac0f23100ea03b59
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lubelogger/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 465c6d55fff0..0e4bb439b082 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -40,7 +40,6 @@ buildDotnetModule rec {
     changelog = "https://github.com/hargata/lubelog/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      esch
       lyndeno
     ];
     mainProgram = "CarCareTracker";
